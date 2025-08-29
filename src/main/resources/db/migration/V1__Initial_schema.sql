CREATE SEQUENCE person_seq INCREMENT BY 50 START WITH 1;

CREATE SEQUENCE product_seq INCREMENT BY 50 START WITH 1;

CREATE TABLE order_entry
(
    id         BIGINT     NOT NULL,
    product_id BIGINT     NULL,
    amount     INT        NOT NULL,
    order_id   UUID       NULL,
    CONSTRAINT pk_orderentry PRIMARY KEY (id)
);

CREATE TABLE orders
(
    id  UUID       NOT NULL,
    person_id BIGINT     NULL,
    CONSTRAINT pk_orders PRIMARY KEY (id)
);

CREATE TABLE person
(
    id         BIGINT       NOT NULL,
    first_name VARCHAR(255) NULL,
    last_name  VARCHAR(255) NULL,
    email      VARCHAR(255) NULL,
    phone      VARCHAR(255) NULL,
    CONSTRAINT pk_person PRIMARY KEY (id)
);

CREATE TABLE product
(
    id            BIGINT       NOT NULL,
    name          VARCHAR(255) NULL,
    `description` VARCHAR(255) NULL,
    price         DOUBLE       NOT NULL,
    CONSTRAINT pk_product PRIMARY KEY (id)
);

ALTER TABLE order_entry
    ADD CONSTRAINT FK_ORDERENTRY_ON_ORDER FOREIGN KEY (order_id) REFERENCES orders (id);

ALTER TABLE order_entry
    ADD CONSTRAINT FK_ORDERENTRY_ON_PRODUCT FOREIGN KEY (product_id) REFERENCES product (id);

ALTER TABLE orders
    ADD CONSTRAINT FK_ORDERS_ON_PERSON FOREIGN KEY (person_id) REFERENCES person (id);