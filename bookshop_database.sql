CREATE DATABASE IF NOT EXISTS campus_bookshop;
USE campus_bookshop;

DROP TABLE IF EXISTS purchases;

CREATE TABLE purchases (
    customer_id VARCHAR(10) PRIMARY KEY,
    customer_name VARCHAR(100),
    purchase_date DATE,
    product_id VARCHAR(20),
    product_name VARCHAR(100),
    product_category VARCHAR(50),
    amount DECIMAL(10, 2)
);

INSERT INTO purchases VALUES
('C001', 'Arinze Eze', '2026-06-01', 'BKS-101', 'CSC 101 Textbook', 'Textbooks', 12500.00),
('C002', 'Mariam Sule', '2026-06-01', 'BKS-301', 'Blue Pen Pack', 'Stationery', 1800.00),
('C003', 'Nathan Chukwu', '2026-06-02', 'BKS-410', 'Project File', 'Departmental Items', 2500.00),
('C004', 'Khadijat Musa', '2026-06-02', 'BKS-220', 'Graph Book', 'Stationery', 2200.00),
('C005', 'Jason Udo', '2026-06-03', 'BKS-510', 'Exam Printing Voucher', 'Printing', 3000.00),
('C006', 'Amaka Eneh', '2026-06-04', 'BKS-102', 'Software Engineering Notes', 'Textbooks', 9500.00),
('C007', 'Sadiq Ibrahim', '2026-06-04', 'BKS-601', 'Bottled Water Pack', 'Snacks', 2000.00),
('C008', 'Nora Akinola', '2026-06-05', 'BKS-302', 'Highlighter Set', 'Stationery', 3500.00),
('C009', 'Victor Nnamani', '2026-06-05', 'BKS-701', 'USB Flash Drive', 'Electronics', 6500.00),
('C010', 'Precious Adekunle', '2026-06-06', 'BKS-511', 'Assignment Binding', 'Printing', 1500.00),
('C011', 'Olamide Yusuf', '2026-06-07', 'BKS-103', 'Database Systems Handout', 'Textbooks', 7000.00),
('C012', 'Nkem Opara', '2026-06-07', 'BKS-411', 'Departmental Dues Receipt', 'Departmental Items', 5000.00),
('C013', 'Tariq Bello', '2026-06-08', 'BKS-303', 'Sticky Notes', 'Stationery', 1200.00),
('C014', 'Gloria Ibe', '2026-06-08', 'BKS-602', 'Biscuit Pack', 'Snacks', 1800.00),
('C015', 'Henry Etim', '2026-06-09', 'BKS-702', 'Phone Charger', 'Electronics', 5500.00),
('C016', 'Favour Martins', '2026-06-10', 'BKS-512', 'Photocopy Credit', 'Printing', 2500.00),
('C017', 'Halima Lawal', '2026-06-10', 'BKS-104', 'Data Structures Manual', 'Textbooks', 11500.00),
('C018', 'Tochukwu Obi', '2026-06-11', 'BKS-304', 'Drawing Board', 'Stationery', 8000.00),
('C019', 'Deborah Sanni', '2026-06-12', 'BKS-412', 'Lab Coat Tag', 'Departmental Items', 2000.00),
('C020', 'Kingsley Ojo', '2026-06-12', 'BKS-603', 'Malt Drink', 'Snacks', 900.00),
('C021', 'Anita Gabriel', '2026-06-13', 'BKS-703', 'Calculator Battery', 'Electronics', 1500.00),
('C022', 'Mustapha Ali', '2026-06-14', 'BKS-513', 'Seminar Poster Print', 'Printing', 4500.00),
('C023', 'Chinonso Nweke', '2026-06-15', 'BKS-105', 'Python Workbook', 'Textbooks', 10500.00),
('C024', 'Sarah Bakare', '2026-06-15', 'BKS-305', 'Stapler', 'Stationery', 2800.00),
('C025', 'Emmanuel George', '2026-06-16', 'BKS-413', 'Departmental Lanyard', 'Departmental Items', 1800.00),
('C026', 'Aminat Kareem', '2026-06-17', 'BKS-604', 'Chin Chin Pack', 'Snacks', 1600.00),
('C027', 'Raphael Okoro', '2026-06-18', 'BKS-704', 'Memory Card', 'Electronics', 9000.00),
('C028', 'Ifeoma Dike', '2026-06-19', 'BKS-514', 'Color Printing', 'Printing', 3500.00),
('C029', 'Yusuf Danjuma', '2026-06-20', 'BKS-106', 'Networking Handout', 'Textbooks', 8500.00),
('C030', 'Esther Umeh', '2026-06-21', 'BKS-306', 'Correction Fluid', 'Stationery', 1300.00),
('C031', 'Bright Afolabi', '2026-06-22', 'BKS-705', 'Scientific Calculator', 'Electronics', 15500.00),
('C032', 'Tosin Akande', '2026-06-23', 'BKS-414', 'Faculty Sticker', 'Departmental Items', 1000.00);

CREATE INDEX idx_category ON purchases (product_category);
CREATE INDEX idx_date ON purchases (purchase_date);

SELECT * FROM purchases
WHERE purchase_date BETWEEN '2026-06-10' AND '2026-06-16';

SELECT * FROM purchases
WHERE product_category = 'Textbooks';
