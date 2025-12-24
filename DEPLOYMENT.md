# VPS Deployment Guide

This guide walks you through deploying your SvelteKit application on a VPS with Docker, Nginx, and SSL certificates.

## Prerequisites

### 1. VPS Requirements
- Ubuntu 20.04+ or Debian 11+
- Minimum 2GB RAM
- 20GB storage
- Root or sudo access

### 2. Domain Setup
- Point your domain's A record to your VPS IP address
- Verify DNS propagation: `nslookup yourdomain.com`

## Installation Steps

### Step 1: Install Docker & Docker Compose

```bash
# Update system
sudo apt update && sudo apt upgrade -y

# Install Docker
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh
sudo usermod -aG docker $USER

# Install Docker Compose v2
sudo apt install docker-compose-plugin

# Logout and login again for group changes to take effect
```

Verify installations:
```bash
docker --version
docker compose version
```

### Step 2: Configure Firewall

```bash
# Allow SSH, HTTP, and HTTPS
sudo ufw allow 22/tcp
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw enable
sudo ufw status
```

### Step 3: Deploy Application Files

Upload your application to the VPS (choose one method):

**Option A: Git Clone**
```bash
cd /opt
sudo git clone <your-repository-url> grana2_website
cd grana2_website
```

**Option B: SCP/RSYNC**
```bash
# From your local machine
rsync -avz --exclude 'node_modules' --exclude '.git' \
  ./ user@your-vps-ip:/opt/grana2_website/
```

### Step 4: Configure Environment Variables

```bash
cd /opt/grana2_website

# Copy example env file
cp .env.example .env

# Edit with your production values
nano .env
```

**Important:** Update these values in `.env`:
- `POSTGRES_PASSWORD` - Strong database password
- `SESSION_SECRET` - Random 32+ character string
- `ORIGIN` - Your domain URL (https://yourdomain.com)
- `DATABASE_URL` - Match with POSTGRES credentials

Generate secure secrets:
```bash
# Generate random password
openssl rand -base64 32

# Generate session secret
openssl rand -hex 32
```

### Step 5: Initial Deployment (HTTP Only)

```bash
# Build and start services
docker compose up -d

# Check logs
docker compose logs -f

# Verify services are running
docker compose ps
```

Test your application at `http://yourdomain.com` or `http://your-vps-ip`

### Step 6: Obtain SSL Certificates

**First, update Nginx config with your domain:**

Edit `nginx/conf.d/default.conf` and replace `yourdomain.com` with your actual domain in the commented HTTPS section.

**Obtain certificates:**

```bash
# Create directories for certbot
mkdir -p ./certbot/www ./certbot/conf

# Run certbot to obtain certificates
docker compose run --rm certbot certonly \
  --webroot \
  --webroot-path=/var/www/certbot \
  --email your-email@example.com \
  --agree-tos \
  --no-eff-email \
  -d yourdomain.com \
  -d www.yourdomain.com

# Check if certificates were created
ls -la ./certbot/conf/live/yourdomain.com/
```

### Step 7: Enable HTTPS

Edit `nginx/conf.d/default.conf`:

1. **Uncomment the HTTPS server block** (lines starting with `# server {`)
2. **Replace `yourdomain.com`** with your actual domain
3. **Uncomment the HTTP redirect** in the HTTP server block
4. **Comment out or remove** the temporary proxy in HTTP server block

```bash
# Reload Nginx configuration
docker compose restart nginx

# Check Nginx logs for errors
docker compose logs nginx
```

Test HTTPS at `https://yourdomain.com`

### Step 8: Verify Auto-Renewal

```bash
# Test certificate renewal (dry run)
docker compose run --rm certbot renew --dry-run
```

The certbot container automatically checks for renewal twice daily.

## Database Management

### Run Migrations

```bash
# Access app container
docker compose exec app sh

# Run migrations
npm run db:push

# Or generate and migrate
npm run db:generate
npm run db:migrate

# Exit container
exit
```

### Database Backup

```bash
# Create backup
docker compose exec db pg_dump -U postgres grana2_db > backup_$(date +%Y%m%d).sql

# Restore backup
cat backup_20231223.sql | docker compose exec -T db psql -U postgres grana2_db
```

### Access Database

```bash
docker compose exec db psql -U postgres -d grana2_db
```

## Deployment Updates

### Deploy New Version

```bash
cd /opt/grana2_website

# Pull latest changes
git pull origin main

# Rebuild and restart
docker compose build app
docker compose up -d

# Run migrations if needed
docker compose exec app npm run db:migrate

# Check logs
docker compose logs -f app
```

### Rollback

```bash
# Stop services
docker compose down

# Revert to previous version
git checkout <previous-commit-hash>

# Rebuild and restart
docker compose build app
docker compose up -d
```

## Monitoring & Logs

```bash
# View all logs
docker compose logs -f

# View specific service logs
docker compose logs -f app
docker compose logs -f nginx
docker compose logs -f db

# View last 100 lines
docker compose logs --tail=100 app

# Check service status
docker compose ps

# Check resource usage
docker stats
```

## Troubleshooting

### Application Won't Start

```bash
# Check logs
docker compose logs app

# Verify environment variables
docker compose exec app env

# Rebuild container
docker compose build --no-cache app
docker compose up -d
```

### Database Connection Issues

```bash
# Check database is running
docker compose ps db

# Test database connection
docker compose exec db psql -U postgres -d grana2_db -c "SELECT 1;"

# Verify DATABASE_URL in .env matches database credentials
```

### SSL Certificate Issues

```bash
# Check certificate status
docker compose run --rm certbot certificates

# Force renewal
docker compose run --rm certbot renew --force-renewal

# Check nginx can access certificates
docker compose exec nginx ls -la /etc/letsencrypt/live/
```

### Nginx 502 Bad Gateway

```bash
# Check if app is running
docker compose ps app

# Check app logs
docker compose logs app

# Verify network connectivity
docker compose exec nginx ping app

# Check nginx config
docker compose exec nginx nginx -t
```

## Security Best Practices

1. **Keep system updated:**
   ```bash
   sudo apt update && sudo apt upgrade -y
   ```

2. **Set up automatic security updates:**
   ```bash
   sudo apt install unattended-upgrades
   sudo dpkg-reconfigure -plow unattended-upgrades
   ```

3. **Configure fail2ban for SSH protection:**
   ```bash
   sudo apt install fail2ban
   sudo systemctl enable fail2ban
   sudo systemctl start fail2ban
   ```

4. **Regular backups:**
   - Set up automated database backups (cron job)
   - Backup .env file securely
   - Backup SSL certificates

5. **Monitor logs regularly:**
   ```bash
   # Set up log rotation
   sudo nano /etc/logrotate.d/docker
   ```

## Performance Optimization

1. **Enable caching in Nginx** (already configured in nginx.conf)
2. **Configure log rotation:**
   ```bash
   # Add to docker-compose.yml under app service:
   logging:
     driver: "json-file"
     options:
       max-size: "10m"
       max-file: "3"
   ```

3. **Database optimization:**
   - Regular VACUUM and ANALYZE
   - Monitor slow queries
   - Add appropriate indexes

## Maintenance Commands

```bash
# Restart all services
docker compose restart

# Restart specific service
docker compose restart app

# Stop all services
docker compose stop

# Remove all containers (keeps volumes)
docker compose down

# Remove containers and volumes (⚠️ deletes data)
docker compose down -v

# View disk usage
docker system df

# Clean up unused images
docker image prune -a

# Full cleanup (⚠️ removes everything not in use)
docker system prune -a --volumes
```

## Support & Additional Resources

- [SvelteKit Documentation](https://kit.svelte.dev/docs)
- [Docker Documentation](https://docs.docker.com/)
- [Let's Encrypt Documentation](https://letsencrypt.org/docs/)
- [Nginx Documentation](https://nginx.org/en/docs/)

## Quick Reference

| Command | Description |
|---------|-------------|
| `docker compose up -d` | Start services in background |
| `docker compose down` | Stop and remove containers |
| `docker compose logs -f app` | Follow app logs |
| `docker compose ps` | List running services |
| `docker compose restart nginx` | Restart Nginx |
| `docker compose exec app sh` | Access app container shell |
| `docker compose exec db psql -U postgres` | Access database |

---

For issues or questions, check the logs first: `docker compose logs -f`
