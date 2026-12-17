# Linux Fundamentals Project - Portfolio Website on AWS EC2

## Description
Personal portfolio website (Home, About, Projects, Contact) deployed inside a Docker container (Nginx) on an AWS EC2 Ubuntu server, automated with Bash scripts & cron, and hardened using Linux security best practices.

## Build and Run Docker Container
```bash
docker build -t mysite:1.0 .
docker run -d --name portfolio-container --restart unless-stopped -p 80:80 mysite:1.0
 ./scripts/deploy.sh
./scripts/deploy.sh
sudo grep -E "hardening_index|tests_executed" /var/log/lynis-report.dat
