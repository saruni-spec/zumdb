# Dockerfile
FROM postgres:16

# Install required dependencies for extensions
RUN apt-get update && apt-get install -y \
    postgresql-16-pgvector \
    postgresql-contrib \
    && rm -rf /var/lib/apt/lists/*

# Set default environment vars (override when running if needed)
ENV POSTGRES_USER=admin
ENV POSTGRES_PASSWORD=admin123
ENV POSTGRES_DB=zumdb



EXPOSE 5435
