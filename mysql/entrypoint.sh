#!/bin/bash

if [ -f /tmp/mysql_root_password.txt]; then
        PASSWORD=$(cat /tmp/mysql_root_password.txt)
        echo "MySQL root password already exists"
    else
        echo "Pasword file not found"
        exit 1
    fi
    # Making it as available as environment variable
    export MYSQL_ROOT_PASSWORD=$PASSWORD
    rm -f /tmp/mysql_root_password.txt
    exec /entrypoint.sh mysqld