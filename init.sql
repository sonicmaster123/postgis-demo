CREATE EXTENSION IF NOT EXISTS postgis;

CREATE TABLE IF NOT EXISTS locations (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    geom GEOMETRY(Point, 4326) NOT NULL
);

INSERT INTO locations (name, geom) VALUES
    ('北京', ST_GeomFromText('POINT(116.4074 39.9042)', 4326)),
    ('上海', ST_GeomFromText('POINT(121.4737 31.2304)', 4326)),
    ('广州', ST_GeomFromText('POINT(113.2644 23.1291)', 4326));
