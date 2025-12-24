#!/bin/bash

# SSL Setup Script for VPS Deployment
# This script helps you obtain SSL certificates and enable HTTPS

set -e

echo "🔐 SSL Certificate Setup Script"
echo "================================"
echo ""

# Check if domain is provided
if [ -z "$1" ]; then
    echo "Usage: ./setup-ssl.sh yourdomain.com"
    echo "Example: ./setup-ssl.sh example.com"
    exit 1
fi

DOMAIN=$1
EMAIL=${2:-admin@$DOMAIN}

echo "Domain: $DOMAIN"
echo "Email: $EMAIL"
echo ""

# Create certbot directories
echo "📁 Creating certbot directories..."
mkdir -p ./certbot/www ./certbot/conf

# Obtain certificates
echo "📜 Obtaining SSL certificates..."
docker compose run --rm certbot certonly \
  --webroot \
  --webroot-path=/var/www/certbot \
  --email $EMAIL \
  --agree-tos \
  --no-eff-email \
  -d $DOMAIN \
  -d www.$DOMAIN

# Check if certificates were created
if [ -d "./certbot/conf/live/$DOMAIN" ]; then
    echo "✅ Certificates obtained successfully!"
    
    # Update Nginx configuration
    echo "🔧 Updating Nginx configuration..."
    sed -i.bak "s/yourdomain.com/$DOMAIN/g" nginx/conf.d/default.conf
    
    # Uncomment HTTPS server block
    sed -i.bak 's/# server {/server {/g; s/#     /    /g; s/# }/}/g' nginx/conf.d/default.conf
    
    echo "🔄 Restarting Nginx..."
    docker compose restart nginx
    
    echo ""
    echo "✨ SSL setup complete!"
    echo "Your site should now be accessible at https://$DOMAIN"
    echo ""
    echo "Next steps:"
    echo "1. Test your site: https://$DOMAIN"
    echo "2. Test certificate renewal: docker compose run --rm certbot renew --dry-run"
    echo ""
else
    echo "❌ Failed to obtain certificates"
    echo "Please check the output above for errors"
    exit 1
fi
