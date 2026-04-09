-- USERS
CREATE TABLE users (
    user_id TEXT PRIMARY KEY,
    name TEXT,
    phone_number TEXT,
    mail_id TEXT,
    billing_address TEXT
);

-- BOOKINGS
CREATE TABLE bookings (
    booking_id TEXT PRIMARY KEY,
    booking_date TEXT,
    room_no TEXT,
    user_id TEXT
);

-- ITEMS
CREATE TABLE items (
    item_id TEXT PRIMARY KEY,
    item_name TEXT,
    item_rate INTEGER
);

-- BOOKING COMMERCIALS
CREATE TABLE booking_commercials (
    id TEXT PRIMARY KEY,
    booking_id TEXT,
    bill_id TEXT,
    bill_date TEXT,
    item_id TEXT,
    item_quantity INTEGER
);

-- SAMPLE DATA
INSERT INTO users VALUES 
('u1','John Doe','9999999999','john@gmail.com','Hyderabad'),
('u2','Sam','8888888888','sam@gmail.com','Chennai');

INSERT INTO bookings VALUES 
('b1','2021-11-10','101','u1'),
('b2','2021-11-15','102','u1'),
('b3','2021-10-05','201','u2');

INSERT INTO items VALUES 
('i1','Paratha',20),
('i2','Veg Curry',100);

INSERT INTO booking_commercials VALUES
('c1','b1','bill1','2021-11-10','i1',5),
('c2','b1','bill1','2021-11-10','i2',2),
('c3','b2','bill2','2021-11-15','i2',15),
('c4','b3','bill3','2021-10-05','i1',60);