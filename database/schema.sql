CREATE TABLE meals (
	id SERIAL PRIMARY KEY,
	name VARCHAR(20) NOT NULL,
	start_time TIME NOT NULL,
	end_time TIME NOT NULL
	CONSTRAINT check_start_end_time
        CHECK (start_time <= end_time)
)

CREATE TABLE categories  (
	id SERIAL PRIMARY KEY,
	name VARCHAR(25) NOT NULL UNIQUE
)

CREATE TABLE meal_category (
	id SERIAL PRIMARY KEY,
	min_quant SMALLINT,
	max_quant SMALLINT,
	id_meal INT REFERENCES meals(id),
	id_category INT REFERENCES categories(id),
	
	CONSTRAINT check_min_max_quant
        CHECK (min_quant <= max_quant)
)

CREATE TABLE meal_weekday (
	id SERIAL PRIMARY KEY,
	id_meal INT REFERENCES meals(id),
	weekday SMALLINT NOT NULL
	CONSTRAINT valid_weekday
        CHECK (weekday BETWEEN 1 AND 7)
)

CREATE TABLE meal_menu (
	id SERIAL PRIMARY KEY,
	id_meal INT REFERENCES meals(id),
	day DATE NOT NULL
)

CREATE TABLE meal_menu_item (
	id SERIAL PRIMARY KEY,
	id_meal_menu INT REFERENCES meal_menu(id),
	id_meal_category INT REFERENCES meal_category(id),
	item VARCHAR(25) NOT NULL
)

CREATE TABLE roles (
	id SERIAL PRIMARY KEY,
	role VARCHAR(10) NOT NULL UNIQUE
)

CREATE TABLE users (
	id SERIAL PRIMARY KEY,
	id_role INT REFERENCES roles(id),
	name TEXT NOT NULL,
	email VARCHAR(100) NOT NULL UNIQUE,
	password_hash TEXT NOT NULL,
	created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	active BOOl NOT NULL DEFAULT TRUE
)

CREATE TYPE order_status AS ENUM ('PENDING', 'APPROVED', 'PREPARING', 'OUT_FOR_DELIVERY', 'DELIVERED', 'CANCELLED')

CREATE TABLE orders (
	id SERIAL PRIMARY KEY,
	id_user INT REFERENCES users(id),
	id_meal_menu INT REFERENCES meal_menu(id),
	status order_status NOT NULL,
	created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	comment VARCHAR(255),
	delivery_location VARCHAR(150)
)

CREATE TABLE order_item (
	id SERIAL PRIMARY KEY,
	id_order INT REFERENCES orders(id),
	id_meal_menu_item INT REFERENCES meal_menu_item(id)
)


