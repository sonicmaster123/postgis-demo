FROM postgis/postgis:15-3.4

ENV POSTGRES_USER=dev_user
ENV POSTGRES_PASSWORD=dev_pass
ENV POSTGRES_DB=dev_gis

COPY init.sql /docker-entrypoint-initdb.d/

EXPOSE 5432