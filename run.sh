#!/bin/bash

export MYSQL_USER=devsecops
export MYSQL_PASSWORD='Bankapp@123'
export MYSQL_DATABASE=bankappdb
export MYSQL_HOST=localhost
export MYSQL_PORT=3306

./mvnw spring-boot:run
