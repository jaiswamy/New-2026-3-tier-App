#!/bin/bash
set -e

sudo apt update && sudo apt install -y mysql-server
sudo systemctl enable --now mysql

# Allow connections from private VPC subnets
sudo sed -i 's/127.0.0.1/0.0.0.0/' /etc/mysql/mysql.conf.d/mysqld.cnf
sudo systemctl restart mysql

sudo mysql -e "
CREATE DATABASE IF NOT EXISTS tasks_db;
CREATE USER IF NOT EXISTS 'app_user'@'10.0.%' IDENTIFIED BY 'StrongPassword123!';
GRANT ALL PRIVILEGES ON tasks_db.* TO 'app_user'@'10.0.%';
FLUSH PRIVILEGES;

USE tasks_db;
CREATE TABLE IF NOT EXISTS tasks (
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(255) NOT NULL,
  completed BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO tasks (title, completed) VALUES 
  ('Verify ALB to Frontend private routing', true),
  ('Test Nginx internal proxy to Backend', false),
  ('Confirm MySQL isolation in private DB subnet', false);
"

echo "Database setup complete."