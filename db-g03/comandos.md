    1  sudo hostnamectl set-hostname db-g03
    2  sudo timedatectl set-timezone America/Guayaquil
    3  sudo apt install mariadb-server -y
    4  sudo mariadb-secure-installation
    5  sudo nano /etc/mysql/mariadb.conf.d/50-server.cnf
    6  sudo apt update
    7  sudo apt install mariadb-server -y
    8  ls -la /etc/mysql/
    9  ls -la /etc/mariadb/ /etc/mariadb/mariadb.conf.d/
   10  grep -rn "bind-address" /etc/mariadb/
   11  sudo ls -la /etc/mariadb/ /etc/mariadb/mariadb.conf.d/
   12  grep -rn "bind-address" /etc/mariadb/
   13  sudo grep -rn "bind-address" /etc/mariadb/
   14  sudo nano /etc/mariadb/mariadb.conf.d/50-server.cnf
   15  sudo systemctl restart mariadb
   16  sudo ss -tlnp | grep 3306
   17  sudo mariadb -e "SELECT user, host FROM mysql.user;"
