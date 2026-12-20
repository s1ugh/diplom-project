-- Drop if exists
DROP TABLE IF EXISTS
    nomenclature, 
    warehouse,
    metrics_handbook,
    product_prices,
    inventory_ledger,
    analysis_result
CASCADE;

-- Nomenclature
CREATE TABLE nomenclature
(
    id integer NOT NULL GENERATED ALWAYS AS IDENTITY,
    code varchar(100) NOT NULL UNIQUE,
    articul varchar(100) NOT NULL,
    nomenclature varchar(250) NOT NULL,
    PRIMARY KEY(id)
);

-- Warehouse
CREATE TABLE warehouse
(
    id integer NOT NULL GENERATED ALWAYS AS IDENTITY,
    warehouse_name varchar(250) NOT NULL UNIQUE,
    PRIMARY KEY(id)
);

-- Metrics
CREATE TABLE metrics_handbook
(
    id integer NOT NULL GENERATED ALWAYS AS IDENTITY,
    metrics_name varchar(250) NOT NULL UNIQUE,
    PRIMARY KEY(id)
);

-- Product_prices
CREATE TABLE product_prices
(
    id integer NOT NULL GENERATED ALWAYS AS IDENTITY,
    nomenclature_id int NOT NULL,
    price numeric(12, 2) NOT NULL,
    period_name date CHECK (EXTRACT(DAY FROM period_name) = 1) NOT NULL,
    created_at timestamptz DEFAULT now() NOT NULL,
    PRIMARY KEY(id),
    CONSTRAINT uq_prices_nomenclature_period UNIQUE (nomenclature_id, period_name)
);

-- Inventory_ledger
CREATE TABLE inventory_ledger
(
    id integer NOT NULL GENERATED ALWAYS AS IDENTITY,
    nomenclature_id int NOT NULL,
    openning_inventory int NOT NULL,
    income int NOT NULL,
    outcome int NOT NULL,
    warehouse_id int NOT NULL,
    period_name date CHECK (EXTRACT(DAY FROM period_name) = 1) NOT NULL,
    PRIMARY KEY(id),
    CONSTRAINT uq_inventory_nomenclature_warehouse_period UNIQUE (nomenclature_id, warehouse_id, period_name)
);

-- Analysis_result
CREATE TABLE analysis_result
(
    id integer NOT NULL GENERATED ALWAYS AS IDENTITY,
    metrics_id integer NOT NULL,
    nomenclature_id int NOT NULL,
    period_name date CHECK (EXTRACT(DAY FROM period_name) = 1) NOT NULL,
    result decimal NOT NULL,
    created_at timestamptz DEFAULT now() NOT NULL,
    PRIMARY KEY(id),
    CONSTRAINT uq_analysis_metrics_nomenclature_period_name UNIQUE (metrics_id, nomenclature_id, period_name)
);

-- Foreign key Nomenclature to Inventory_ledger
ALTER TABLE inventory_ledger
    ADD CONSTRAINT Fk_Nomenclature_TO_Inventory_ledger
    FOREIGN KEY (nomenclature_id)
    REFERENCES nomenclature(id)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

-- Foreign key Warehouse to Inventory_ledger
ALTER TABLE inventory_ledger
    ADD CONSTRAINT Fk_Warehouse_TO_Inventory_ledger
    FOREIGN KEY (warehouse_id)
    REFERENCES warehouse(id)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

-- Foreign key Nomenclature to Product_prices
ALTER TABLE product_prices
    ADD CONSTRAINT Fk_Nomenclature_TO_Product_prices
    FOREIGN KEY (nomenclature_id)
    REFERENCES nomenclature(id)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

-- Foreign key Metrics_handbook to Analysis_result
ALTER TABLE analysis_result
    ADD CONSTRAINT Fk_Metrics_handbook_TO_Analysis_result
    FOREIGN KEY (metrics_id)
    REFERENCES metrics_handbook(id)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

-- Foreign key Nomenclature to Analysis_result
ALTER TABLE analysis_result
    ADD CONSTRAINT Fk_Nomenclature_TO_Analysis_result
    FOREIGN KEY (nomenclature_id)
    REFERENCES nomenclature(id)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
