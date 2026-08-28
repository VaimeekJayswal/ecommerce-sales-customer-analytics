BEGIN
    DBMS_RANDOM.SEED(12345);
END;
/

BEGIN
    INSERT INTO categories (category_name, active_flag)
    VALUES ('Electronics', 'Y');

    INSERT INTO categories (category_name, active_flag)
    VALUES ('Home and Kitchen', 'Y');

    INSERT INTO categories (category_name, active_flag)
    VALUES ('Fashion', 'Y');

    INSERT INTO categories (category_name, active_flag)
    VALUES ('Beauty and Personal Care', 'Y');

    INSERT INTO categories (category_name, active_flag)
    VALUES ('Sports and Outdoors', 'Y');

    INSERT INTO categories (category_name, active_flag)
    VALUES ('Books and Media', 'Y');

    INSERT INTO categories (category_name, active_flag)
    VALUES ('Toys and Games', 'Y');

    INSERT INTO categories (category_name, active_flag)
    VALUES ('Grocery', 'Y');

    INSERT INTO categories (category_name, active_flag)
    VALUES ('Office Supplies', 'Y');

    INSERT INTO categories (category_name, active_flag)
    VALUES ('Pet Supplies', 'Y');

    COMMIT;
END;
/

DECLARE
    v_category_id NUMBER;
    v_category_name VARCHAR2(100);
    v_category_position NUMBER;
    v_product_position NUMBER;
    v_cost NUMBER(10,2);
    v_price NUMBER(10,2);
BEGIN
    FOR i IN 1..120 LOOP

        v_category_position := CEIL(i / 12);
        v_product_position := MOD(i - 1, 12) + 1;

        SELECT category_id, category_name
        INTO v_category_id, v_category_name
        FROM (
            SELECT
                category_id,
                category_name,
                ROW_NUMBER() OVER (
                    ORDER BY category_id
                ) AS rn
            FROM categories
        )
        WHERE rn = v_category_position;

        v_cost :=
            ROUND(
                5 + DBMS_RANDOM.VALUE(0, 145),
                2
            );

        v_price :=
            ROUND(
                v_cost *
                (
                    1 + DBMS_RANDOM.VALUE(0.20, 1.35)
                ),
                2
            );

        INSERT INTO products (
            category_id,
            sku,
            product_name,
            unit_price,
            unit_cost,
            active_flag
        )
        VALUES (
            v_category_id,
            'SKU' || TO_CHAR(i, 'FM0000'),
            v_category_name || ' Series ' ||
                TO_CHAR(v_product_position, 'FM00'),
            v_price,
            v_cost,
            'Y'
        );

    END LOOP;

    COMMIT;
END;
/

DECLARE
    v_signup_date DATE;
    v_first_name VARCHAR2(60);
    v_last_name VARCHAR2(60);
    v_city VARCHAR2(100);
    v_state VARCHAR2(100);
BEGIN
    FOR i IN 1..600 LOOP

        v_signup_date :=
            TRUNC(ADD_MONTHS(SYSDATE, -30)) +
            TRUNC(
                DBMS_RANDOM.VALUE(
                    0,
                    TRUNC(SYSDATE) -
                    TRUNC(ADD_MONTHS(SYSDATE, -30)) + 1
                )
            );

        v_first_name :=
            CASE MOD(i - 1, 20)
                WHEN 0 THEN 'James'
                WHEN 1 THEN 'Emma'
                WHEN 2 THEN 'Liam'
                WHEN 3 THEN 'Olivia'
                WHEN 4 THEN 'Noah'
                WHEN 5 THEN 'Ava'
                WHEN 6 THEN 'Ethan'
                WHEN 7 THEN 'Sophia'
                WHEN 8 THEN 'Lucas'
                WHEN 9 THEN 'Mia'
                WHEN 10 THEN 'Daniel'
                WHEN 11 THEN 'Isabella'
                WHEN 12 THEN 'Henry'
                WHEN 13 THEN 'Charlotte'
                WHEN 14 THEN 'Alexander'
                WHEN 15 THEN 'Amelia'
                WHEN 16 THEN 'Michael'
                WHEN 17 THEN 'Harper'
                WHEN 18 THEN 'Benjamin'
                ELSE 'Evelyn'
            END;

        v_last_name :=
            CASE MOD(i - 1, 20)
                WHEN 0 THEN 'Smith'
                WHEN 1 THEN 'Johnson'
                WHEN 2 THEN 'Williams'
                WHEN 3 THEN 'Brown'
                WHEN 4 THEN 'Jones'
                WHEN 5 THEN 'Garcia'
                WHEN 6 THEN 'Miller'
                WHEN 7 THEN 'Davis'
                WHEN 8 THEN 'Rodriguez'
                WHEN 9 THEN 'Martinez'
                WHEN 10 THEN 'Hernandez'
                WHEN 11 THEN 'Lopez'
                WHEN 12 THEN 'Wilson'
                WHEN 13 THEN 'Anderson'
                WHEN 14 THEN 'Thomas'
                WHEN 15 THEN 'Taylor'
                WHEN 16 THEN 'Moore'
                WHEN 17 THEN 'Jackson'
                WHEN 18 THEN 'Martin'
                ELSE 'Lee'
            END;

        v_city :=
            CASE MOD(i - 1, 10)
                WHEN 0 THEN 'New York'
                WHEN 1 THEN 'Los Angeles'
                WHEN 2 THEN 'Chicago'
                WHEN 3 THEN 'Houston'
                WHEN 4 THEN 'Phoenix'
                WHEN 5 THEN 'Philadelphia'
                WHEN 6 THEN 'San Antonio'
                WHEN 7 THEN 'San Diego'
                WHEN 8 THEN 'Dallas'
                ELSE 'San Jose'
            END;

        v_state :=
            CASE MOD(i - 1, 10)
                WHEN 0 THEN 'NY'
                WHEN 1 THEN 'CA'
                WHEN 2 THEN 'IL'
                WHEN 3 THEN 'TX'
                WHEN 4 THEN 'AZ'
                WHEN 5 THEN 'PA'
                WHEN 6 THEN 'TX'
                WHEN 7 THEN 'CA'
                WHEN 8 THEN 'TX'
                ELSE 'CA'
            END;

        INSERT INTO customers (
            first_name,
            last_name,
            email,
            phone,
            city,
            state,
            country,
            signup_date
        )
        VALUES (
            v_first_name,
            v_last_name,
            LOWER(
                v_first_name || '.' ||
                v_last_name ||
                TO_CHAR(i) ||
                '@example.com'
            ),
            TO_CHAR(
                TRUNC(
                    DBMS_RANDOM.VALUE(
                        2000000000,
                        9999999999
                    )
                )
            ),
            v_city,
            v_state,
            'USA',
            v_signup_date
        );

    END LOOP;

    COMMIT;
END;
/

DECLARE
    v_today DATE := TRUNC(SYSDATE);

    v_customer_id NUMBER;
    v_customer_rank NUMBER;
    v_signup_date DATE;
    v_order_id NUMBER;
    v_order_date DATE;

    v_product_id NUMBER;
    v_product_rank NUMBER;
    v_unit_price NUMBER(10,2);

    v_items NUMBER;
    v_qty NUMBER;
    v_discount NUMBER(5,4);
    v_line_total NUMBER(12,2);
    v_net_total NUMBER(12,2);

    v_payment_status VARCHAR2(20);
    v_payment_method VARCHAR2(30);
    v_payment_amount NUMBER(12,2);
    v_payment_date DATE;

    v_order_status VARCHAR2(20);

    v_shipped_date DATE;
    v_expected_date DATE;
    v_delivered_date DATE;
    v_carrier VARCHAR2(100);

    v_random NUMBER;
    v_season_weight NUMBER;
    v_month_number NUMBER;
BEGIN
    FOR i IN 1..2800 LOOP

        v_customer_rank :=
            LEAST(
                600,
                TRUNC(
                    POWER(
                        DBMS_RANDOM.VALUE,
                        1.65
                    ) * 600
                ) + 1
            );

        SELECT customer_id, signup_date
        INTO v_customer_id, v_signup_date
        FROM (
            SELECT
                customer_id,
                signup_date,
                ROW_NUMBER() OVER (
                    ORDER BY customer_id
                ) AS rn
            FROM customers
        )
        WHERE rn = v_customer_rank;

        LOOP

            v_order_date :=
                v_signup_date +
                TRUNC(
                    DBMS_RANDOM.VALUE(
                        0,
                        GREATEST(
                            1,
                            v_today - v_signup_date + 1
                        )
                    )
                );

            v_month_number :=
                TO_NUMBER(
                    TO_CHAR(
                        v_order_date,
                        'MM'
                    )
                );

            v_season_weight :=
                CASE v_month_number
                    WHEN 1 THEN 0.72
                    WHEN 2 THEN 0.68
                    WHEN 3 THEN 0.75
                    WHEN 4 THEN 0.78
                    WHEN 5 THEN 0.82
                    WHEN 6 THEN 0.86
                    WHEN 7 THEN 0.88
                    WHEN 8 THEN 0.82
                    WHEN 9 THEN 0.84
                    WHEN 10 THEN 0.90
                    WHEN 11 THEN 0.98
                    WHEN 12 THEN 1.00
                    ELSE 0.75
                END;

            EXIT WHEN DBMS_RANDOM.VALUE <= v_season_weight;

        END LOOP;

        INSERT INTO orders (
            customer_id,
            order_date,
            order_status,
            sales_channel
        )
        VALUES (
            v_customer_id,
            v_order_date,
            'PROCESSING',
            CASE
                WHEN DBMS_RANDOM.VALUE < 0.70
                    THEN 'WEB'
                ELSE 'MOBILE'
            END
        )
        RETURNING order_id
        INTO v_order_id;

        v_random := DBMS_RANDOM.VALUE;

        IF v_random < 0.18 THEN
            v_items := 1;
        ELSIF v_random < 0.50 THEN
            v_items := 2;
        ELSIF v_random < 0.77 THEN
            v_items := 3;
        ELSIF v_random < 0.92 THEN
            v_items := 4;
        ELSE
            v_items := 5;
        END IF;

        v_net_total := 0;

        FOR j IN 1..v_items LOOP

            v_product_rank :=
                LEAST(
                    120,
                    TRUNC(
                        POWER(
                            DBMS_RANDOM.VALUE,
                            1.70
                        ) * 120
                    ) + 1
                );

            SELECT product_id, unit_price
            INTO v_product_id, v_unit_price
            FROM (
                SELECT
                    product_id,
                    unit_price,
                    ROW_NUMBER() OVER (
                        ORDER BY product_id
                    ) AS rn
                FROM products
            )
            WHERE rn = v_product_rank;

            v_random := DBMS_RANDOM.VALUE;

            IF v_random < 0.55 THEN
                v_qty := 1;
            ELSIF v_random < 0.82 THEN
                v_qty := 2;
            ELSIF v_random < 0.94 THEN
                v_qty := 3;
            ELSIF v_random < 0.985 THEN
                v_qty := 4;
            ELSE
                v_qty := 5;
            END IF;

            v_random := DBMS_RANDOM.VALUE;

            IF v_random < 0.08 THEN
                v_discount := 0.20;
            ELSIF v_random < 0.22 THEN
                v_discount := 0.10;
            ELSIF v_random < 0.32 THEN
                v_discount := 0.05;
            ELSE
                v_discount := 0;
            END IF;

            v_line_total :=
                ROUND(
                    v_qty *
                    v_unit_price *
                    (1 - v_discount),
                    2
                );

            v_net_total :=
                v_net_total +
                v_line_total;

            INSERT INTO order_items (
                order_id,
                product_id,
                quantity,
                unit_price,
                discount_pct
            )
            VALUES (
                v_order_id,
                v_product_id,
                v_qty,
                v_unit_price,
                v_discount
            );

        END LOOP;

        IF DBMS_RANDOM.VALUE < 0.025 THEN
            v_payment_status := 'FAILED';
        ELSE
            v_payment_status := 'SUCCESS';
        END IF;

        v_random := DBMS_RANDOM.VALUE;

        IF v_random < 0.08 THEN
            v_payment_method := 'GIFT_CARD';
        ELSIF v_random < 0.45 THEN
            v_payment_method := 'CREDIT_CARD';
        ELSIF v_random < 0.74 THEN
            v_payment_method := 'PAYPAL';
        ELSE
            v_payment_method := 'APPLE_PAY';
        END IF;

        v_payment_amount := v_net_total;

        v_payment_date :=
            LEAST(
                v_today,
                v_order_date +
                TRUNC(
                    DBMS_RANDOM.VALUE(
                        0,
                        3
                    )
                )
            );

        INSERT INTO payments (
            order_id,
            payment_date,
            payment_method,
            payment_status,
            payment_amount
        )
        VALUES (
            v_order_id,
            v_payment_date,
            v_payment_method,
            v_payment_status,
            v_payment_amount
        );

        IF v_payment_status = 'FAILED' THEN

            IF DBMS_RANDOM.VALUE < 0.55 THEN

                UPDATE orders
                SET order_status = 'CANCELLED'
                WHERE order_id = v_order_id;

            ELSE

                UPDATE orders
                SET order_status = 'PROCESSING'
                WHERE order_id = v_order_id;

            END IF;

        ELSE

            IF v_order_date >= v_today - 12 THEN

                UPDATE orders
                SET order_status = 'PROCESSING'
                WHERE order_id = v_order_id;

            ELSE

                IF DBMS_RANDOM.VALUE < 0.025 THEN
                    v_order_status := 'RETURNED';
                ELSE
                    v_order_status := 'DELIVERED';
                END IF;

                UPDATE orders
                SET order_status = v_order_status
                WHERE order_id = v_order_id;

                v_shipped_date :=
                    v_order_date +
                    TRUNC(
                        DBMS_RANDOM.VALUE(
                            1,
                            4
                        )
                    );

                v_expected_date :=
                    v_shipped_date +
                    TRUNC(
                        DBMS_RANDOM.VALUE(
                            3,
                            8
                        )
                    );

                IF v_order_status = 'RETURNED' THEN

                    v_delivered_date :=
                        LEAST(
                            v_today,
                            v_expected_date +
                            TRUNC(
                                DBMS_RANDOM.VALUE(
                                    1,
                                    5
                                )
                            )
                        );

                ELSE

                    IF DBMS_RANDOM.VALUE < 0.10 THEN

                        v_delivered_date :=
                            LEAST(
                                v_today,
                                v_expected_date +
                                TRUNC(
                                    DBMS_RANDOM.VALUE(
                                        1,
                                        5
                                    )
                                )
                            );

                    ELSE

                        v_delivered_date :=
                            v_expected_date -
                            TRUNC(
                                DBMS_RANDOM.VALUE(
                                    0,
                                    2
                                )
                            );

                    END IF;

                END IF;

                v_random := DBMS_RANDOM.VALUE;

                IF v_random < 0.28 THEN
                    v_carrier := 'UPS';
                ELSIF v_random < 0.53 THEN
                    v_carrier := 'FedEx';
                ELSIF v_random < 0.75 THEN
                    v_carrier := 'USPS';
                ELSIF v_random < 0.92 THEN
                    v_carrier := 'DHL';
                ELSE
                    v_carrier := 'Local';
                END IF;

                INSERT INTO shipments (
                    order_id,
                    carrier,
                    shipped_date,
                    expected_delivery_date,
                    delivered_date,
                    shipment_status
                )
                VALUES (
                    v_order_id,
                    v_carrier,
                    v_shipped_date,
                    v_expected_date,
                    v_delivered_date,
                    v_order_status
                );

            END IF;

        END IF;

    END LOOP;

    COMMIT;
END;
/