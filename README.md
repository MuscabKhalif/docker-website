# Dockerised Website with One-Command Deploy

A static website served by **Nginx** inside a **Docker** container, with a **Bash** script that rebuilds and redeploys it in one command.

## How it works

1. `index.html` is the website.
2. The `Dockerfile` starts from the official `nginx:alpine` image and copies the page into the folder Nginx serves from.
3. `deploy.sh` stops and removes the old container, builds a fresh image and starts a new container on port 8080.

## Run it

```bash
chmod +x deploy.sh
./deploy.sh
```

Then open http://localhost:8080

## What I learned

- **Images are snapshots.** Changing `index.html` does nothing to a running container until the image is rebuilt.
- **Port mapping:** `-p 8080:80` connects port 8080 on my machine to port 80 inside the container.
- **Automating the redeploy** with Bash turns four manual commands into one.

## Next steps

- [ ] Deploy the container to AWS EC2 with Terraform
- [ ] Add a GitHub Actions pipeline to redeploy on every push