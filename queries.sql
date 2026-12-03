-- Лабораторна робота №1. PostgreSQL / SQL
-- Рівень 3: усі завдання рівнів 1, 2 та 3.
-- Перед запуском перевірте назви стовпців у Table Editor Supabase.
-- Запити лише читають дані (SELECT), нічого не змінюють у базі.

-- =========================================================
-- РІВЕНЬ 1. SELECT
-- =========================================================

-- 1.1 Усі записи клієнтів.
SELECT * FROM customers;

-- 1.2 Назви та ціни товарів.
SELECT product_name, unit_price
FROM products;

-- 1.3 Контактні дані співробітників.
SELECT first_name, last_name, phone, email
FROM employees;

-- РІВЕНЬ 1. WHERE

-- 1.4 Клієнти з Києва.
SELECT *
FROM customers
WHERE city = 'Київ';

-- 1.5 Товари дорожчі за 25000 грн.
SELECT product_name, unit_price
FROM products
WHERE unit_price > 25000;

-- 1.6 Замовлення зі статусом delivered.
SELECT *
FROM orders
WHERE order_status = 'delivered';

-- 1.7 Співробітники відділу продажів (посада містить слово «продаж»).
SELECT first_name, last_name, title
FROM employees
WHERE title ILIKE '%продаж%';

-- РІВЕНЬ 1. ORDER BY

-- 1.8 Товари від дешевших до дорожчих.
SELECT product_name, unit_price
FROM products
ORDER BY unit_price ASC;

-- 1.9 Клієнти за алфавітом контактної особи.
SELECT contact_name, city, customer_type
FROM customers
ORDER BY contact_name ASC;

-- 1.10 Замовлення від найновіших до найстаріших.
SELECT order_id, order_date, order_status
FROM orders
ORDER BY order_date DESC;

-- РІВЕНЬ 1. LIMIT

-- 1.11 Десять найдорожчих товарів.
SELECT product_name, unit_price
FROM products
ORDER BY unit_price DESC
LIMIT 10;

-- 1.12 П'ять останніх замовлень.
SELECT order_id, order_date
FROM orders
ORDER BY order_date DESC, order_id DESC
LIMIT 5;

-- 1.13 Перші вісім клієнтів за алфавітом.
SELECT contact_name, city
FROM customers
ORDER BY contact_name
LIMIT 8;


-- =========================================================
-- РІВЕНЬ 2. LIKE
-- =========================================================

-- 2.1 Імена клієнтів, що починаються на «Іван».
SELECT contact_name, city
FROM customers
WHERE contact_name ILIKE 'Іван%';

-- 2.2 Товари, у назві яких є phone або телефон.
SELECT product_name, unit_price
FROM products
WHERE product_name ILIKE '%phone%'
   OR product_name ILIKE '%телефон%';

-- 2.3 Власний LIKE: прізвище/ім'я контакту закінчується на «енко».
SELECT contact_name, city
FROM customers
WHERE contact_name ILIKE '%енко';

-- 2.4 Власний LIKE: товари, назва яких починається з Samsung.
SELECT product_name, unit_price
FROM products
WHERE product_name ILIKE 'Samsung%';

-- 2.5 Власний LIKE: email клієнта з доменом gmail.com.
SELECT contact_name, email
FROM customers
WHERE email ILIKE '%@gmail.com';


-- =========================================================
-- РІВЕНЬ 2. AND, OR, NOT
-- =========================================================

-- 2.6 Товари дорожчі за 15000 і дешевші за 50000 грн.
SELECT product_name, unit_price
FROM products
WHERE unit_price > 15000
  AND unit_price < 50000;

-- 2.7 Юридичні особи з Києва або Львова.
SELECT contact_name, city, customer_type
FROM customers
WHERE city IN ('Київ', 'Львів')
  AND customer_type = 'company';

-- 2.8 Власний: активні товари дорожчі за 10000 грн, що є на складі.
SELECT product_name, unit_price, units_in_stock
FROM products
WHERE unit_price > 10000
  AND units_in_stock > 0
  AND NOT discontinued;

-- 2.9 Власний: замовлення не зі статусом cancelled або returned.
SELECT order_id, order_date, order_status
FROM orders
WHERE NOT (order_status IN ('cancelled', 'returned'));

-- 2.10 Власний: клієнти з Києва або Харкова, але не тестові контакти.
SELECT contact_name, city
FROM customers
WHERE city IN ('Київ', 'Харків')
  AND contact_name NOT ILIKE '%тест%';

-- 2.11 Власний: дорогі товари Samsung або Apple.
SELECT product_name, unit_price
FROM products
WHERE unit_price >= 20000
  AND (product_name ILIKE '%Samsung%' OR product_name ILIKE '%Apple%');


-- =========================================================
-- РІВЕНЬ 2. IN, BETWEEN, IS NULL / IS NOT NULL
-- =========================================================

-- 2.12 Клієнти з чотирьох заданих міст.
SELECT contact_name, city
FROM customers
WHERE city IN ('Київ', 'Харків', 'Одеса', 'Дніпро');

-- 2.13 Товари в діапазоні 10000–30000 грн.
SELECT product_name, unit_price
FROM products
WHERE unit_price BETWEEN 10000 AND 30000;

-- 2.14 IN: замовлення з обраними статусами.
SELECT order_id, order_status, order_date
FROM orders
WHERE order_status IN ('delivered', 'shipped', 'processing');

-- 2.15 IN: співробітники з Києва, Харкова або Львова.
SELECT first_name, last_name, city
FROM employees
WHERE city IN ('Київ', 'Харків', 'Львів');

-- 2.16 BETWEEN: товари з кількістю на складі від 5 до 25.
SELECT product_name, units_in_stock
FROM products
WHERE units_in_stock BETWEEN 5 AND 25;

-- 2.17 BETWEEN: замовлення за перший квартал 2024 року.
SELECT order_id, order_date
FROM orders
WHERE order_date BETWEEN DATE '2024-01-01' AND DATE '2024-03-31'
ORDER BY order_date;

-- 2.18 IS NULL: клієнти без назви компанії.
SELECT contact_name, city
FROM customers
WHERE company_name IS NULL;

-- 2.19 IS NOT NULL: клієнти, у яких вказана назва компанії.
SELECT contact_name, company_name, city
FROM customers
WHERE company_name IS NOT NULL;

-- 2.20 IS NULL: замовлення, які ще не мають дати відправлення.
SELECT order_id, order_date, shipped_date
FROM orders
WHERE shipped_date IS NULL;

-- 2.21 IS NOT NULL: замовлення з відомою датою відправлення.
SELECT order_id, order_date, shipped_date
FROM orders
WHERE shipped_date IS NOT NULL;


-- =========================================================
-- РІВЕНЬ 2. КОМБІНОВАНІ УМОВИ (5 запитів)
-- =========================================================

-- 2.22 Активна техніка середнього/високого сегмента, без чохлів.
SELECT product_name, unit_price, units_in_stock
FROM products
WHERE unit_price BETWEEN 15000 AND 60000
  AND units_in_stock > 0
  AND NOT discontinued
  AND product_name NOT ILIKE '%чохол%'
ORDER BY unit_price DESC;

-- 2.23 Контакти великих міст з наявною електронною поштою.
SELECT contact_name, city, email, customer_type
FROM customers
WHERE city IN ('Київ', 'Харків', 'Львів', 'Одеса')
  AND email IS NOT NULL
  AND contact_name NOT ILIKE '%тест%';

-- 2.24 Замовлення за період, що вже відправлені або мають статус delivered.
SELECT order_id, order_date, shipped_date, order_status
FROM orders
WHERE order_date BETWEEN DATE '2024-01-01' AND DATE '2024-12-31'
  AND (shipped_date IS NOT NULL OR order_status = 'delivered');

-- 2.25 Товари Apple/Samsung у заданому ціновому діапазоні.
SELECT product_name, unit_price
FROM products
WHERE unit_price BETWEEN 10000 AND 50000
  AND (product_name ILIKE '%Apple%' OR product_name ILIKE '%Samsung%');

-- 2.26 Клієнти-компанії з контактами у вибраних містах і з телефоном.
SELECT contact_name, company_name, city, phone
FROM customers
WHERE customer_type = 'company'
  AND city IN ('Київ', 'Львів', 'Дніпро')
  AND phone IS NOT NULL;


-- =========================================================
-- РІВЕНЬ 2. СОРТУВАННЯ ЗА КІЛЬКОМА ПОЛЯМИ ТА OFFSET
-- =========================================================

-- 2.27 Спочатку категорія, потім ціна за спаданням.
SELECT product_name, category_id, unit_price
FROM products
ORDER BY category_id ASC, unit_price DESC;

-- 2.28 Спочатку тип клієнта, потім місто та контакт.
SELECT contact_name, customer_type, city
FROM customers
ORDER BY customer_type, city, contact_name;

-- 2.29 Замовлення: статус, дата (новіші першими), номер.
SELECT order_id, order_status, order_date
FROM orders
ORDER BY order_status, order_date DESC, order_id DESC;

-- 2.30 Пагінація товарів: перша сторінка (10 рядків).
SELECT product_name, unit_price
FROM products
ORDER BY product_name
LIMIT 10 OFFSET 0;

-- 2.31 Пагінація товарів: друга сторінка (наступні 10 рядків).
SELECT product_name, unit_price
FROM products
ORDER BY product_name
LIMIT 10 OFFSET 10;


-- =========================================================
-- РІВЕНЬ 3. СКЛАДНІ LIKE + ЛОГІЧНІ ОПЕРАТОРИ
-- =========================================================

-- 3.1 Samsung або Apple, але без товарів зі словом «чохол».
SELECT product_name, unit_price
FROM products
WHERE (product_name ILIKE '%Samsung%' OR product_name ILIKE '%Apple%')
  AND product_name NOT ILIKE '%чохол%';

-- 3.2 Товари з назвами phone/телефон, але не аксесуари.
SELECT product_name, unit_price
FROM products
WHERE (product_name ILIKE '%phone%' OR product_name ILIKE '%телефон%')
  AND product_name NOT ILIKE '%чохол%'
  AND product_name NOT ILIKE '%кабель%';

-- 3.3 Контакти з Gmail або корпоративною поштою, крім тестових.
SELECT contact_name, email
FROM customers
WHERE (email ILIKE '%@gmail.com' OR email ILIKE '%@technomart.ua')
  AND contact_name NOT ILIKE '%тест%';

-- 3.4 Активні товари Apple/Samsung у наявності.
SELECT product_name, unit_price, units_in_stock
FROM products
WHERE (product_name ILIKE '%Apple%' OR product_name ILIKE '%Samsung%')
  AND NOT discontinued
  AND units_in_stock > 0;


-- =========================================================
-- РІВЕНЬ 3. ВКЛАДЕНІ ЛОГІЧНІ УМОВИ
-- =========================================================

-- 3.5 Товари дорожчі за 20000 у категоріях 1/2 АБО дешевші за 5000.
SELECT product_name, category_id, unit_price
FROM products
WHERE ((category_id IN (1, 2) AND unit_price > 20000)
       OR unit_price < 5000);

-- 3.6 Активні товари (Apple/Samsung або категорії 1/2), які є на складі.
SELECT product_name, category_id, unit_price, units_in_stock
FROM products
WHERE NOT discontinued
  AND units_in_stock > 0
  AND ((product_name ILIKE '%Apple%' OR product_name ILIKE '%Samsung%')
       OR category_id IN (1, 2));

-- 3.7 Клієнти з обраних міст: компанії з телефоном або фізособи з email.
SELECT contact_name, city, customer_type, phone, email
FROM customers
WHERE city IN ('Київ', 'Львів', 'Харків', 'Дніпро')
  AND ((customer_type = 'company' AND phone IS NOT NULL)
       OR (customer_type = 'individual' AND email IS NOT NULL));


-- =========================================================
-- РІВЕНЬ 3. АНАЛІТИЧНІ ЗАПИТИ
-- =========================================================

-- 3.8 Звіт товарів із 5+ умовами: ціна, наявність, активність,
-- категорія, назва, виключення аксесуарів.
SELECT product_name, category_id, unit_price, units_in_stock
FROM products
WHERE unit_price BETWEEN 5000 AND 60000
  AND units_in_stock > 0
  AND NOT discontinued
  AND category_id IN (1, 2, 3, 4)
  AND (product_name ILIKE '%Samsung%'
       OR product_name ILIKE '%Apple%'
       OR product_name ILIKE '%Xiaomi%'
       OR product_name ILIKE '%Google%')
  AND product_name NOT ILIKE '%чохол%'
ORDER BY category_id, unit_price DESC;

-- 3.9 Аналіз клієнтської бази: тип, географія, наявність контактів.
SELECT contact_name, city, customer_type,
       CASE
           WHEN customer_type = 'company' AND city = 'Київ'
               THEN 'Корпоративний клієнт столиці'
           WHEN customer_type = 'company'
               THEN 'Корпоративний клієнт регіону'
           WHEN city IN ('Київ', 'Харків', 'Львів')
               THEN 'Фізична особа з великого міста'
           ELSE 'Інший роздрібний клієнт'
       END AS customer_segment
FROM customers
WHERE email IS NOT NULL
  AND phone IS NOT NULL
  AND contact_name NOT ILIKE '%тест%'
  AND city IS NOT NULL
ORDER BY customer_type, city, contact_name;


-- =========================================================
-- РІВЕНЬ 3. ДОСЛІДЖЕННЯ ДАНИХ ТА ЗАКОНОМІРНОСТЕЙ
-- =========================================================

-- Цінові сегменти (3+ запити).

-- 3.10 Кількість товарів і середня ціна в кожному ціновому сегменті.
SELECT
    CASE
        WHEN unit_price < 5000 THEN 'Бюджетний'
        WHEN unit_price < 20000 THEN 'Середній'
        WHEN unit_price < 50000 THEN 'Преміум'
        ELSE 'Люкс'
    END AS price_segment,
    COUNT(*) AS product_count,
    ROUND(AVG(unit_price), 2) AS average_price
FROM products
GROUP BY price_segment
ORDER BY MIN(unit_price);

-- 3.11 Найдорожчі товари кожної категорії.
SELECT DISTINCT ON (category_id)
       category_id, product_name, unit_price
FROM products
ORDER BY category_id, unit_price DESC;

-- 3.12 Розподіл товарів за діапазонами цін.
SELECT
    CASE
        WHEN unit_price < 10000 THEN 'До 10000'
        WHEN unit_price < 30000 THEN '10000–29999'
        WHEN unit_price < 50000 THEN '30000–49999'
        ELSE '50000 і більше'
    END AS price_range,
    COUNT(*) AS product_count
FROM products
GROUP BY price_range
ORDER BY MIN(unit_price);

-- Географічний розподіл клієнтів (4+ запити).

-- 3.13 Кількість клієнтів у кожному місті.
SELECT city, COUNT(*) AS customer_count
FROM customers
WHERE city IS NOT NULL
GROUP BY city
ORDER BY customer_count DESC, city;

-- 3.14 Кількість компаній та фізичних осіб у кожному місті.
SELECT city, customer_type, COUNT(*) AS customer_count
FROM customers
WHERE city IS NOT NULL
GROUP BY city, customer_type
ORDER BY city, customer_type;

-- 3.15 Міста з найбільшою кількістю юридичних осіб.
SELECT city, COUNT(*) AS company_count
FROM customers
WHERE customer_type = 'company'
  AND city IS NOT NULL
GROUP BY city
ORDER BY company_count DESC, city
LIMIT 10;

-- 3.16 Частка клієнтів за типом у відсотках.
SELECT customer_type,
       COUNT(*) AS customer_count,
       ROUND(100.0 * COUNT(*) / NULLIF((SELECT COUNT(*) FROM customers), 0), 2)
           AS share_percent
FROM customers
GROUP BY customer_type
ORDER BY customer_count DESC;

-- Часові патерни замовлень (3+ запити).

-- 3.17 Кількість замовлень по місяцях.
SELECT DATE_TRUNC('month', order_date)::date AS order_month,
       COUNT(*) AS orders_count
FROM orders
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY order_month;

-- 3.18 Кількість замовлень по днях тижня.
SELECT
    TO_CHAR(order_date, 'Day') AS weekday,
    EXTRACT(ISODOW FROM order_date) AS weekday_number,
    COUNT(*) AS orders_count
FROM orders
GROUP BY weekday, weekday_number
ORDER BY weekday_number;

-- 3.19 Середня сума доставки (freight) по місяцях.
SELECT DATE_TRUNC('month', order_date)::date AS order_month,
       ROUND(AVG(freight), 2) AS average_freight,
       COUNT(*) AS orders_count
FROM orders
WHERE freight IS NOT NULL
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY order_month;


-- =========================================================
-- РІВЕНЬ 3. КРЕАТИВНІ ЗАПИТИ (5 запитів)
-- =========================================================

-- 3.20 Товари, які потребують поповнення запасу.
-- Бізнес-логіка: запас не перевищує рівень повторного замовлення.
SELECT product_name, units_in_stock, reorder_level
FROM products
WHERE NOT discontinued
  AND units_in_stock <= reorder_level
ORDER BY units_in_stock ASC, product_name;

-- 3.21 Товари з високою вартістю складського залишку.
-- Бізнес-логіка: оцінюємо заморожені в запасах кошти.
SELECT product_name, unit_price, units_in_stock,
       ROUND(unit_price * units_in_stock, 2) AS stock_value
FROM products
WHERE units_in_stock > 0
ORDER BY stock_value DESC
LIMIT 10;

-- 3.22 Клієнти, у яких відсутній хоча б один канал зв'язку.
-- Бізнес-логіка: знайти записи, які варто доповнити.
SELECT contact_name, city, phone, email
FROM customers
WHERE phone IS NULL OR email IS NULL
ORDER BY city, contact_name;

-- 3.23 Замовлення з простроченою потрібною датою та без відправлення.
-- Бізнес-логіка: список замовлень, які потребують перевірки.
SELECT order_id, order_date, required_date, shipped_date, order_status
FROM orders
WHERE shipped_date IS NULL
  AND required_date < CURRENT_DATE
  AND order_status NOT IN ('cancelled', 'delivered')
ORDER BY required_date;

-- 3.24 Співробітники та кількість підлеглих.
-- Бізнес-логіка: огляд структури команди за полем reports_to.
SELECT manager.employee_id,
       manager.first_name,
       manager.last_name,
       COUNT(employee.employee_id) AS subordinate_count
FROM employees AS manager
LEFT JOIN employees AS employee
       ON employee.reports_to = manager.employee_id
GROUP BY manager.employee_id, manager.first_name, manager.last_name
ORDER BY subordinate_count DESC, manager.last_name;
