CREATE DATABASE Jharkhands_tourism;
GO
USE Jharkhands_tourism;
GO


CREATE TABLE userdata (
    id INT PRIMARY KEY IDENTITY(1,1),
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL, 
    phone VARCHAR(20),
    location VARCHAR(100),
    registration_date DATETIME DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE vendors (
    id INT PRIMARY KEY IDENTITY(1,1),
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    address VARCHAR(255),
    bank_details VARCHAR(255), 
    verification_status VARCHAR(50) DEFAULT 'pending', 
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE homestays (
    id INT PRIMARY KEY IDENTITY(1,1),
    vendor_id INT FOREIGN KEY REFERENCES vendors(id),
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    availability BIT DEFAULT 1, 
    description TEXT
);


CREATE TABLE bookings (
    id INT PRIMARY KEY IDENTITY(1,1),
    user_id INT FOREIGN KEY REFERENCES userdata(id),
    homestay_id INT FOREIGN KEY REFERENCES homestays(id),
    check_in_date DATE NOT NULL,
    check_out_date DATE NOT NULL,
    num_guests INT NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    notes TEXT, 
    status VARCHAR(50) DEFAULT 'pending', 
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE payments (
    id INT PRIMARY KEY IDENTITY(1,1),
    booking_id INT FOREIGN KEY REFERENCES bookings(id),
    amount DECIMAL(10,2) NOT NULL,
    payment_status VARCHAR(50) DEFAULT 'pending', 
    payment_date DATETIME DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE certificates (
    id INT PRIMARY KEY IDENTITY(1,1),
    booking_id INT FOREIGN KEY REFERENCES bookings(id),
    certificate_hash VARCHAR(255) NOT NULL, 
    issued_at DATETIME DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE reviews (
    id INT PRIMARY KEY IDENTITY(1,1),
    user_id INT FOREIGN KEY REFERENCES userdata(id),
    homestay_id INT FOREIGN KEY REFERENCES homestays(id),
    rating INT NOT NULL CHECK (rating BETWEEN 1 AND 5), 
    comment TEXT,
    review_date DATETIME DEFAULT CURRENT_TIMESTAMP
);


CREATE INDEX idx_homestay_location ON homestays(location);
CREATE INDEX idx_booking_user ON bookings(user_id);
CREATE INDEX idx_review_homestay ON reviews(homestay_id);