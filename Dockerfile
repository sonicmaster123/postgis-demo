FROM postgis/postgis:15-3.4

ENV POSTGRES_USER=dev_user
ENV POSTGRES_PASSWORD=dev_pass
ENV POSTGRES_DB=dev_gis

COPY init.sql /docker-entrypoint-initdb.d/
COPY verify_gis.sh /docker-entrypoint-initdb.d/

RUN chmod +x /docker-entrypoint-initdb.d/verify_gis.sh

EXPOSE 5432