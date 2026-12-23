FROM debian:12

RUN apt-get update \
 && apt-get install -y mariadb-server \
 && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /run/mysqld && chown mysql:mysql /run/mysqld

COPY init.sql /tmp/init.sql

RUN service mariadb start \
 && mariadb < /tmp/init.sql \
 && service mariadb stop

EXPOSE 3306

CMD ["mariadbd", "--user=mysql", "--bind-address=0.0.0.0"]
