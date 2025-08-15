# Dell-Control

A containerized automation system for managing Dell servers and PCs through IPMI and API controls. This project provides scheduled power management, fan control, and remote server operations using Docker and cron jobs. Just another lazy way to keep my servers quiet AND cool. 

## Features

### Server Management (IPMI)
- **Power Control**: Automated startup and shutdown of Dell servers via IPMI
- **Fan Control**: Dynamic fan speed management based on temperature thresholds
- **Temperature Monitoring**: Real-time temperature readings with configurable alerts

### PC Management (API)
- **Remote Power Control**: PC startup and shutdown via API endpoints
- **Scheduled Operations**: Automated power management on configurable schedules

### Configuration
- **Flexible Control**: Enable/disable individual features via configuration file
- **Customizable Schedules**: Configure cron schedules for all operations
- **Multi-Network Support**: Connect to multiple VLANs and networks

## Configuration

### Environment Variables
Configure the following in your `.env` file:

#### IPMI Server Settings
- `IPADDR`: Dell server IPMI IP address
- `USERNAME`: IPMI username
- `PASS`: IPMI password
- `TEMPHIGH`: High temperature threshold for fan control
- `TEMPLOW`: Low temperature threshold for fan control

#### PC Server Settings
- `PCIPADDR`: PC server API IP address
- `PCUSERNAME`: PC API username
- `PCPASS`: PC API password

#### User Access
- `USERPASS`: SSH password for container access

#### Cron Schedules (Optional)
- `CRON_PCSTARTUP`: PC startup schedule (default: `0 6 * * *` - 6 AM daily)
- `CRON_PCSHUTDOWN`: PC shutdown schedule (default: `0 22 * * *` - 10 PM daily)
- `CRON_STARTUP`: Server startup schedule (default: `0 6 * * *`)
- `CRON_SHUTDOWN`: Server shutdown schedule (default: `0 22 * * *`)
- `CRON_FANCONTROL`: Fan control check interval (default: `*/5 * * * *` - every 5 minutes)

### Feature Control (scripts/control.txt)
Enable or disable features by setting values to 1 (enabled) or 0 (disabled):

```bash
SHUTDOWN=0      # Server shutdown control
STARTUP=0       # Server startup control
FANCONTROL=0    # Fan speed control
PCSTARTUP=0     # PC startup control
PCSHUTDOWN=1    # PC shutdown control
```

## Installation & Usage

### Build and Run
```bash
# Build the Docker image
docker build -t ubuntu-cron .

# Run with Docker Compose
docker-compose up -d
```

### Network Configuration
The container connects to multiple networks:
- `mesh_net` 
- `vlan20` 
- `vlan1` 

Ensure these networks exist or modify `docker-compose.yml` accordingly.

## How It Works

1. **Container Startup**: The entrypoint script configures SSH access, sets up cron schedules, and starts services
2. **Scheduled Operations**: Cron jobs execute the management scripts based on configured schedules
3. **Feature Control**: Scripts check `control.txt` flags before executing operations
4. **IPMI Operations**: Uses `ipmitool` for Dell server power and fan control
5. **PC Operations**: Uses `curl` to send API requests for PC power management
6. **Fan Control**: Monitors temperature and adjusts fan speeds dynamically to maintain optimal cooling and noise levels

## Requirements

- Docker and Docker Compose
- Network access to target servers
- Dell servers with IPMI enabled
- PCs with compatible power management APIs
- External Docker networks (mesh_net, vlan20, vlan1)

## Security Notes

- Store sensitive credentials in `.env` file (not in version control)
- Use strong passwords for IPMI and API access
- Ensure network security for IPMI and API endpoints
- Container runs with SSH access for management purposes