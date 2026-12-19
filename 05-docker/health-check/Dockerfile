# STATEMENT: Start from Alpine Linux - small, fast, and its package server works here
FROM alpine:3.19

# STATEMENT: Set the working folder inside the container to /app
WORKDIR /app

# STATEMENT: Copy my health_check.sh from my laptop into the container's /app folder
COPY health_check.sh .

# STATEMENT: Give the script permission to run
RUN chmod +x health_check.sh

# STATEMENT: Install bash + procps (for pgrep and free) + coreutils (for df)
# apk = Alpine's package manager, like apt-get for Ubuntu
RUN apk add --no-cache bash procps coreutils

# STATEMENT: When the container starts, run the health check script with bash
CMD ["bash", "./health_check.sh"]
