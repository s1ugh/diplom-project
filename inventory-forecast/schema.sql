-- Nomenclature
CREATE TABLE Nomenclature
(
    id integer NOT NULL GENERATED ALWAYS AS IDENTITY,
    code varchar(100) NOT NULL UNIQUE,
    articul varchar(100) NOT NULL,
    nomenclature varchar(250) NOT NULL,
    PRIMARY KEY(id)
);

-- Warehouse
CREATE TABLE Warehouse
(
    id integer NOT NULL GENERATED ALWAYS AS IDENTITY,
    warehouse_name varchar(250) NOT NULL UNIQUE,
    PRIMARY KEY(id)
);

