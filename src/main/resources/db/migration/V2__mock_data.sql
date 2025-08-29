INSERT INTO person (id, first_name, last_name, email, phone) VALUES
                                                                 (1, 'Alice', 'Smith', 'alice.smith@example.com', '1234567890'),
                                                                 (2, 'Bob', 'Johnson', 'bob.johnson@example.com', '0987654321');

INSERT INTO product (id, name, description, price) VALUES
                                                       (1, 'Laptop', 'High performance laptop', 1200.00),
                                                       (2, 'Mouse', 'Wireless mouse', 25.50),
                                                       (3, 'Keyboard', 'Mechanical keyboard', 75.00);

INSERT INTO orders (id, person_id) VALUES
    ("cb8e5dc3-34d7-46ce-b73f-5b3ec4d8215d", 1);

INSERT INTO order_entry (id, product_id, amount, order_id) VALUES
                                                               (1, 1, 1, "cb8e5dc3-34d7-46ce-b73f-5b3ec4d8215d"),
                                                               (2, 2, 2, "cb8e5dc3-34d7-46ce-b73f-5b3ec4d8215d");
