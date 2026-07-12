# TLS 1.2 RSA Research

A small laboratory for researching HTTP, HTTPS, and TLS 1.2 with RSA.

## Requirements

- Docker
- mkcert

## Run

```bash
make trust
make up
```

The application will be available at:

- http://localhost
- https://localhost

## Useful commands

```bash
make logs      # View container logs
make restart   # Restart container
make stop      # Stop container
make clean     # Remove container and image
```
