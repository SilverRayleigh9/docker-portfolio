# Docker Portfolio Project

This project is a Docker-based portfolio website built with React and Vite, using Nginx for production deployment and Traefik for routing and SSL.

## Development Workflow

### Real-time Development with HMR

This project now supports real-time development with Hot Module Replacement (HMR), allowing you to see changes immediately without manual rebuilds.

To start the development environment:

```bash
# Start the development server
# The -p flag ensures consistent container naming
docker-compose -p portfolio -f docker-compose-base.yml -f docker-compose-dev.yml up -d vite-dev
```

Once started, you can access your site at:
- https://portfolio.exostia.wip

Any changes you make to your code will be immediately reflected in the browser without needing to refresh the page.

### How It Works

The development environment:
- Uses Vite's development server with Hot Module Replacement
- Runs inside a Docker container
- Is accessible through Traefik with SSL
- Automatically rebuilds and updates the browser when files change

### Production Deployment

For production deployment, you still use the build process:

```bash
# Build the production assets
./yarn build

# Deploy using production configuration
docker-compose -f docker-compose-base.yml -f docker-compose-prod.yml up -d
```

This creates an optimized build in the `dist` folder that Nginx serves in production.

## Project Structure

- `www/`: Contains the React/Vite application
- `docker/`: Contains Docker configuration files
- `config/`: Contains Traefik configuration
- `docker-compose-*.yml`: Docker Compose files for different environments

## Commands

- `docker-compose -p portfolio -f docker-compose-base.yml -f docker-compose-dev.yml up -d vite-dev`: Start the development environment with HMR
- `docker-compose -p portfolio -f docker-compose-base.yml -f docker-compose-dev.yml down`: Stop the development environment
- `./yarn build`: Build the production assets
- `./yarn [command]`: Run any Yarn command inside the devtools container