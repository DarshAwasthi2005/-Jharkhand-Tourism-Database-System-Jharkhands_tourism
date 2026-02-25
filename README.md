# -Jharkhand-Tourism-Database-System-Jharkhands_tourism
📌 Project Overview

This project implements a relational database system for a Jharkhand Tourism Management Platform, designed to manage users, vendors, homestays, bookings, payments, reviews, and digital certificates.

The database supports core tourism operations such as homestay listings, secure bookings, vendor management, user reviews, and payment tracking, ensuring data integrity and scalability for real-world applications.

🏗️ Database Name
Jharkhands_tourism
📂 Database Schema Overview
👤 userdata

Stores registered tourist/user information.

Column	Description
id	Unique user ID
name	User full name
email	Unique email address
password	Encrypted password
phone	Contact number
location	User location
registration_date	Account creation timestamp


🏪 vendors

Stores information about homestay owners/vendors.

Column	Description
id	Unique vendor ID
name	Vendor name
email	Unique email
phone	Contact number
address	Vendor address
bank_details	Payment details
verification_status	Vendor verification state
created_at	Vendor registration date


🏠 homestays

Stores homestay listings managed by vendors.

Column	Description
id	Homestay ID
vendor_id	Linked vendor
name	Homestay name
location	Homestay location
price	Price per night
availability	Availability status
description	Property description


📅 bookings

Manages user bookings for homestays.

Column	Description
id	Booking ID
user_id	Booking user
homestay_id	Booked homestay
check_in_date	Check-in date
check_out_date	Check-out date
num_guests	Number of guests
total_amount	Booking cost
status	Booking status
created_at	Booking date


💳 payments

Tracks booking payments.

Column	Description
id	Payment ID
booking_id	Linked booking
amount	Payment amount
payment_status	Payment state
payment_date	Payment timestamp


🏅 certificates

Stores digitally issued booking certificates (e.g., QR/Blockchain hashes).

Column	Description
id	Certificate ID
booking_id	Related booking
certificate_hash	Unique certificate hash
issued_at	Issue date


⭐ reviews

Stores user reviews and ratings for homestays.

Column	Description
id	Review ID
user_id	Reviewer
homestay_id	Reviewed homestay
rating	Rating (1–5)
comment	Review text
review_date	Review timestamp


🔗 Relationships

Users → Bookings (One-to-Many)

Vendors → Homestays (One-to-Many)

Homestays → Bookings (One-to-Many)

Bookings → Payments (One-to-One / One-to-Many)

Bookings → Certificates (One-to-One)

Users → Reviews → Homestays (Many-to-Many)


⚡ Indexing for Performance

Indexes are created to improve query efficiency:

idx_homestay_location   → homestays(location)
idx_booking_user       → bookings(user_id)
idx_review_homestay    → reviews(homestay_id)


🛠️ Technologies Used

SQL Server (T-SQL)

Relational Database Design

Indexes & Constraints

Primary & Foreign Keys


🚀 Use Cases

Tourism booking platforms

Government tourism portals

Homestay & eco-tourism systems

Academic DBMS projects

Hackathon & startup prototypes

Unique constraints on emails

Foreign key relationships

Rating validation using CHECK constraint

Default timestamps for auditing


📝 Future Enhancements

Admin panel support

Role-based access control

Dynamic pricing system

Cancellation & refund module

Analytics & reporting
