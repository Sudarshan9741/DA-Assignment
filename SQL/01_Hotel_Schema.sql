PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS booking_commercials;
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS items;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    phone_number TEXT NOT NULL,
    mail_id TEXT NOT NULL,
    billing_address TEXT NOT NULL
);

CREATE TABLE bookings (
    booking_id TEXT PRIMARY KEY,
    booking_date TEXT NOT NULL,
    room_no TEXT NOT NULL,
    user_id TEXT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE items (
    item_id TEXT PRIMARY KEY,
    item_name TEXT NOT NULL,
    item_rate REAL NOT NULL
);

CREATE TABLE booking_commercials (
    id TEXT PRIMARY KEY,
    booking_id TEXT NOT NULL,
    bill_id TEXT NOT NULL,
    bill_date TEXT NOT NULL,
    item_id TEXT NOT NULL,
    item_quantity REAL NOT NULL,
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);

INSERT INTO users (user_id, name, phone_number, mail_id, billing_address) VALUES
('21wrcxuy-67erfn', 'John Doe', '97XXXXXXX0', 'john.doe@example.com', 'XX, Street Y, ABC City'),
('21wrcxuy-91trmn', 'Jane Smith', '98XXXXXXX1', 'jane.smith@example.com', '12, Lake View Road, ABC City'),
('21wrcxuy-14pqrs', 'Alex Brown', '96XXXXXXX2', 'alex.brown@example.com', '88, Green Park, XYZ City'),
('21wrcxuy-55klmn', 'Priya Shah', '95XXXXXXX3', 'priya.shah@example.com', '44, Sunrise Avenue, PQR City');

INSERT INTO bookings (booking_id, booking_date, room_no, user_id) VALUES
('bk-09f3e-95hj', '2021-10-15 12:00:00', 'rm-bhf9-aerjn', '21wrcxuy-67erfn'),
('bk-09f3e-11ab2', '2021-11-05 09:30:00', 'rm-102', '21wrcxuy-67erfn'),
('bk-09f3e-22cd3', '2021-11-20 18:15:00', 'rm-201', '21wrcxuy-91trmn'),
('bk-09f3e-33ef4', '2021-12-02 10:00:00', 'rm-202', '21wrcxuy-14pqrs'),
('bk-09f3e-44gh5', '2021-11-28 20:45:00', 'rm-103', '21wrcxuy-55klmn');

INSERT INTO items (item_id, item_name, item_rate) VALUES
('itm-a9e8-q8fu', 'Tawa Paratha', 18),
('itm-a07vh-aer8', 'Mix Veg', 89),
('itm-w978-23u4', 'Paneer Butter Masala', 300),
('itm-k234-xy67', 'Laundry Service', 120);

INSERT INTO booking_commercials (id, booking_id, bill_id, bill_date, item_id, item_quantity) VALUES
('q34r-3q4o8-q34u', 'bk-09f3e-95hj', 'bl-0a87y-q340', '2021-10-20 12:03:22', 'itm-a9e8-q8fu', 5),
('q3o4-ahn32-o2u4', 'bk-09f3e-95hj', 'bl-0a87y-q340', '2021-10-20 12:03:22', 'itm-a07vh-aer8', 8),
('134lr-oyfo8-3qk4', 'bk-09f3e-11ab2', 'bl-34qhd-r7h8', '2021-10-25 12:05:37', 'itm-w978-23u4', 2),
('34qj-k3q4h-q34k', 'bk-09f3e-11ab2', 'bl-34qhd-r7h8', '2021-10-25 12:05:37', 'itm-k234-xy67', 1),
('55aa-bb11-cc22', 'bk-09f3e-11ab2', 'bl-11nov-b2021', '2021-11-06 09:32:10', 'itm-a9e8-q8fu', 10),
('55aa-bb11-cc23', 'bk-09f3e-11ab2', 'bl-11nov-b2021', '2021-11-06 09:32:10', 'itm-w978-23u4', 3),
('66bb-cc22-dd33', 'bk-09f3e-22cd3', 'bl-21nov-c2021', '2021-11-20 18:20:10', 'itm-a9e8-q8fu', 2),
('66bb-cc22-dd34', 'bk-09f3e-22cd3', 'bl-21nov-c2021', '2021-11-20 18:20:10', 'itm-w978-23u4', 3),
('77cc-dd33-ee44', 'bk-09f3e-33ef4', 'bl-30nov-d2021', '2021-11-30 10:15:00', 'itm-a07vh-aer8', 3),
('77cc-dd33-ee45', 'bk-09f3e-33ef4', 'bl-30nov-d2021', '2021-11-30 10:15:00', 'itm-k234-xy67', 5),
('88dd-ee44-ff55', 'bk-09f3e-44gh5', 'bl-28nov-e2021', '2021-11-28 20:48:00', 'itm-a9e8-q8fu', 2),
('88dd-ee44-ff56', 'bk-09f3e-44gh5', 'bl-28nov-e2021', '2021-11-28 20:48:00', 'itm-w978-23u4', 1);
