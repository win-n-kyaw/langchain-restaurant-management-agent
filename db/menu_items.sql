-- 1. Enum type (Postgres requires this separately)
CREATE TYPE spice_level_enum AS ENUM (
    'none',
    'mild',
    'medium',
    'hot',
    'very_hot'
);

-- 2. Table definition
CREATE TABLE menu_items (
    item_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    category_id INTEGER,
    base_price NUMERIC(10,2) NOT NULL,
    prep_time_minutes INTEGER,
    calories INTEGER,
    spice_level spice_level_enum,
    is_active BOOLEAN DEFAULT TRUE,
    is_featured BOOLEAN DEFAULT FALSE,
    cost_of_goods NUMERIC(10,2),
    image_url VARCHAR(255),
    display_order INTEGER,
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_menu_items_category
        FOREIGN KEY (category_id)
        REFERENCES categories(category_id)
        ON DELETE SET NULL
);
