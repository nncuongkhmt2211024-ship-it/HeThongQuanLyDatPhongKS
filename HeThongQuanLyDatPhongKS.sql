Create DATABASE HotelDB;
CREATE SCHEMA hotel;
CREATE TABLE RoomTypes(
    room_type_id  SERIAL PRIMARY KEY ,
    type_name VARCHAR(50) NOT NULL UNIQUE,
    price_per_night NUMERIC(10,2) CHECK ( price_per_night>0 ),
    max_capacity INT CHECK ( max_capacity>0 )
);
CREATE TABLE Rooms(
    room_id SERIAL PRIMARY KEY ,
    room_number VARCHAR(10) NOT NULL UNIQUE,
    room_type_id INT,
    status VARCHAR,
    FOREIGN KEY(room_type_id) REFERENCES RoomTypes(room_type_id)
);
CREATE TABLE Customers(
    customer_id SERIAL PRIMARY KEY ,
    full_name VARCHAR(100) NOT NULL ,
    email VARCHAR(15) UNIQUE NOT NULL ,
    phone VARCHAR(15) NOT NULL
);
CREATE TABLE Booking(
    booking_id SERIAL PRIMARY KEY ,
    customer_id INT,
    room_id INT,
    check_in DATE NOT NULL ,
    check_out DATE NOT NULL ,
    status VARCHAR(20) CHECK ( status IN ('Pending','Confirment', 'Cancelled') ),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (room_id) REFERENCES Rooms(room_id)
);
CREATE TABLE Payment(
    payment_id SERIAL PRIMARY KEY ,
    booking_id INT,
    amount NUMERIC(10,2) CHECK ( amount>=0 ),
    payment_date DATE NOT NULL ,
    method VARCHAR(20) CHECK ( method IN ('Credit','Card','Cash','Bank Transfer') ),
    FOREIGN KEY (booking_id) REFERENCES Booking(booking_id)
);
