#!/usr/bin/env bash

if [ "$UID" -ne 0 ]; then
    echo -e "\e[0;31mTen skrypt musi być uruchomiony z uprawnieniami administratora (sudo).\e[0;37m";
    exit 1;
fi

if [ -z "$1" ]; then
    echo -e "\e[0;31mNie podano katalogu z plikami do udostępnienia. Użycie: ./run.sh /ścieżka/do/katalogu\e[0;37m";
    exit 1;
fi 

chmod u=rw,g=r,o=r -R $1 # ustawienie uprawnień do katalogu z plikami
docker build --tag nginx_pliki . # budowanie kontenera
  
docker run -d \
      --name nginx_pliki \
      -p 443:443 \
      -v "$1":/var/www/html/repo:ro \
      nginx_pliki \

echo -e "\e[0;32mKontener Docker został uruchomiony. Serwer Nginx nasłuchuje na porcie 443 i udostępnia pliki z katalogu: $1\e[0;37m"

# Skrypt tworzący i odpalający kontener Docker z serwerem Nginx, 
# który udostępnia pliki z katalogu podanego jako argument. 
# Kontener będzie nasłuchiwał na porcie 443 i będzie miał dostęp do katalogu z plikami 
#w trybie tylko do odczytu. 
