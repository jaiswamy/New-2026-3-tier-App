FROM mysql:8.0

# Set default database credentials matching your backend config
ENV MYSQL_ROOT_PASSWORD=RootPassword123!
ENV MYSQL_DATABASE=tasks_db
ENV MYSQL_USER=app_user
ENV MYSQL_PASSWORD=StrongPassword123!

# Copy initialization script to run automatically on container creation
COPY setup-db.sh /docker-entrypoint-initdb.d/
RUN chmod +x /docker-entrypoint-initdb.d/setup-db.sh

EXPOSE 3306