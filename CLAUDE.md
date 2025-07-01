# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a **Jambonz Mini** installation - a Docker-based, single-server deployment of the Jambonz CPaaS (Communications Platform as a Service) platform. Jambonz provides VoIP calling, SMS, WebRTC, TTS/STT, and telephony application development capabilities.

## Architecture

### Core Components
- **MySQL Database** (port 3307) - Configuration and call data storage
- **Redis Cache** (port 6380) - Session management and caching  
- **Drachtio SIP Server** (port 5060/9022) - SIP protocol handling
- **RTPEngine** (port 22222) - Media proxy for audio/video streams
- **Nginx Reverse Proxy** (port 8080) - Load balancing and routing

### Jambonz Services
- **API Server** (port 3005) - REST API (custom fixed image: `jambonz-api-fixed`)
- **Web Interface** (port 3001) - Management dashboard
- **SBC Call Router** (port 4000) - Call routing logic
- **SBC Registrar** (port 4001) - SIP registration handling
- **SBC Inbound** (port 4002) - Incoming call processing
- **SBC Outbound** (port 4003) - Outgoing call processing

### Electron App
The repository includes an Electron application (basic template) with:
- `main.js` - Main process
- `renderer.js` - Renderer process
- `preload.js` - Preload script

## Development Commands

### Docker Management
```bash
# Start all services
./start.sh

# Start services manually
docker-compose up -d

# Stop services
docker-compose down

# View service status
docker-compose ps

# View logs
docker-compose logs [service-name]

# Restart specific service
docker-compose restart [service-name]
```

### Database Operations
```bash
# Initialize database (first run)
docker-compose exec -T mysql mysql -u root -pJambonzR0ck$ < db-init.sql

# Update database schema
./update-database.sh

# Create backup
docker-compose exec mysql mysqldump -u admin -pJambonzR0ck$ jambones > backup_$(date +%Y%m%d_%H%M%S).sql

# Connect to database
docker-compose exec mysql mysql -u admin -pJambonzR0ck$ jambones
```

### Electron Development
```bash
# Start Electron app
npm start
```

### Custom Docker Images
```bash
# Build API server fix (adds missing 'request' module)
docker build -t jambonz-api-fixed -f Dockerfile-api-fix .

# Build webapp fix (if needed)
docker build -t jambonz-webapp-fixed -f Dockerfile-webapp-fix .
```

## Configuration

### Environment Variables
Key variables in `start.sh` and docker-compose:
- `PUBLIC_IP` - Server's public IP address
- `DRACHTIO_HOST` - Drachtio server address
- `CORS_ORIGIN` - Web interface CORS configuration
- `REACT_APP_API_BASE_URL` - API endpoint for webapp

### Port Mappings (Adapted for Conflicts)
- MySQL: 3307 (instead of 3306)
- Redis: 6380 (instead of 6379)  
- API Server: 3005 (instead of 3000, avoids Grafana conflict)
- SIP: 5060 (UDP/TCP)
- SIP-TLS: 5061

### Database Credentials
- Root: `root` / `JambonzR0ck$`
- User: `admin` / `JambonzR0ck$`
- Database: `jambones`

## Key Architecture Decisions

### Custom API Server Image
The API server uses a custom Docker image (`jambonz-api-fixed`) that adds the missing `request` npm module to resolve dependency issues with the official image.

### Port Conflicts Resolution
Several ports have been modified to avoid conflicts with common services:
- MySQL moved to 3307 (local MySQL conflict)
- Redis moved to 6380 (local Redis conflict)
- API moved to 3005 (Grafana conflict)

### Drachtio Configuration
The Drachtio server runs in foreground mode (no `--daemon` flag) to ensure container stability.

## Health Checks and Monitoring

### Service Health
```bash
# Check all services
docker-compose ps

# Test API health
curl -s http://YOUR_IP:3005/v1/health

# Test web interface
curl -s http://YOUR_IP:3001
```

### Database Health
```bash
# Test database connection
docker-compose exec mysql mysqladmin ping -h localhost -u root -pJambonzR0ck$

# Show tables
docker-compose exec mysql mysql -u admin -pJambonzR0ck$ jambones -e "SHOW TABLES;"
```

## Security Considerations

- **Default credentials** must be changed in production
- **Firewall configuration** required for SIP ports
- **SSL/TLS certificates** needed for production deployment
- **Network security** - limit access to management interfaces

## Access URLs

- **Web Interface**: http://YOUR_IP:3001 (admin/admin)
- **API Server**: http://YOUR_IP:3005
- **API Documentation**: http://YOUR_IP:3005/docs

## Common Issues

1. **Port conflicts** - Resolved by using non-standard ports
2. **API server dependencies** - Fixed with custom Docker image
3. **Drachtio connectivity** - Resolved by removing daemon mode
4. **Database initialization** - Use root user for initial setup
5. **CORS errors** - Ensure CORS_ORIGIN matches your IP

## Data Persistence

- **MySQL data**: Stored in Docker volume `mysql-data`
- **Configuration**: Stored in database
- **Backups**: Use provided scripts for regular backups