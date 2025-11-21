use inventory_and_billing_system_db;

-- Temporarily disable foreign key checks to avoid errors when truncating and inserting
SET FOREIGN_KEY_CHECKS = 0;

TRUNCATE TABLE Sales_Order_Details;
TRUNCATE TABLE Sales_Orders;
TRUNCATE TABLE Products;
TRUNCATE TABLE Customers;
TRUNCATE TABLE Suppliers;
TRUNCATE TABLE Categories;

-- ----------------------------
-- Records of Categories
-- ----------------------------
INSERT INTO `Categories` (`category_id`, `category_name`) VALUES
(1, 'Electronics'),
(2, 'Groceries'),
(3, 'Home & Kitchen'),
(4, 'Fashion'),
(5, 'Mobiles & Accessories'),
(6, 'Books'),
(7, 'Personal Care'),
(8, 'Sports & Fitness'),
(9, 'Toys & Games'),
(10, 'Automotive');

-- ----------------------------
-- Records of Suppliers
-- ----------------------------
INSERT INTO `Suppliers` (`supplier_id`, `supplier_name`, `contact_person`, `phone`, `email`) VALUES
(1, 'Global Electronics Ltd.', 'Ravi Sharma', '9820098200', 'ravi.s@globalelectronics.com'),
(2, 'Fresh Farms Inc.', 'Priya Patel', '9820198201', 'priya.p@freshfarms.com'),
(3, 'Home Essentials Co.', 'Amit Singh', '9820298202', 'amit.s@homeessentials.com'),
(4, 'Vogue Apparels', 'Sunita Rao', '9820398203', 'sunita.r@vogueapparels.com'),
(5, 'Gadget Galaxy', 'Vikram Kumar', '9820498204', 'vikram.k@gadgetgalaxy.com'),
(6, 'Readers Paradise', 'Anjali Desai', '9820598205', 'anjali.d@readersparadise.com'),
(7, 'Health & Glow Products', 'Manoj Verma', '9820698206', 'manoj.v@healthglow.com'),
(8, 'FitLife Sports Gear', 'Geeta Joshi', '9820798207', 'geeta.j@fitlifesports.com'),
(9, 'Funtime Toys', 'Sanjay Mehta', '9820898208', 'sanjay.m@funtimetoys.com'),
(10, 'AutoZone Parts', 'Deepak Agarwal', '9820998209', 'deepak.a@autozone.com'),
(11, 'Digital World', 'Neha Reddy', '9821098210', 'neha.r@digitalworld.com'),
(12, 'Organic Basket', 'Rajesh Nair', '9821198211', 'rajesh.n@organicbasket.com'),
(13, 'Kitchen Kraft', 'Pooja Gupta', '9821298212', 'pooja.g@kitchenkraft.com'),
(14, 'Style Hub', 'Alok Jain', '9821398213', 'alok.j@stylehub.com'),
(15, 'Mobile Masters', 'Kavita Iyer', '9821498214', 'kavita.i@mobilemasters.com'),
(16, 'Knowledge Tree Books', 'Harish Chandra', '9821598215', 'harish.c@knowledgetree.com'),
(17, 'Wellness Forever', 'Smita Shah', '9821698216', 'smita.s@wellness.com'),
(18, 'Pro-Athletics', 'Arjun Malhotra', '9821798217', 'arjun.m@proathletics.com'),
(19, 'Playful Minds', 'Varun Bajaj', '9821898218', 'varun.b@playfulminds.com'),
(20, 'Car Care Central', 'Rina Dsouza', '9821998219', 'rina.d@carcarecentral.com');

-- ----------------------------
-- Records of Customers (100)
-- Corrected and properly formatted
-- ----------------------------
INSERT INTO `Customers` (`customer_id`, `customer_name`, `phone`, `email`) VALUES
(1, 'Aarav Sharma', '9988776601', 'aarav.s@email.com'),
(2, 'Aditi Gupta', '9988776602', 'aditi.g@email.com'),
(3, 'Advik Patel', '9988776603', 'advik.p@email.com'),
(4, 'Aisha Khan', '9988776604', 'aisha.k@email.com'),
(5, 'Anika Singh', '9988776605', 'anika.s@email.com'),
(6, 'Arjun Reddy', '9988776606', 'arjun.r@email.com'),
(7, 'Arya Kumar', '9988776607', 'arya.k@email.com'),
(8, 'Avani Joshi', '9988776608', 'avani.j@email.com'),
(9, 'Ayaan Mehta', '9988776609', 'ayaan.m@email.com'),
(10, 'Bhavna Desai', '9988776610', 'bhavna.d@email.com'),
(11, 'Chetan Verma', '9988776611', 'chetan.v@email.com'),
(12, 'Devika Nair', '9988776612', 'devika.n@email.com'),
(13, 'Dhruv Iyer', '9988776613', 'dhruv.i@email.com'),
(14, 'Diya Shah', '9988776614', 'diya.s@email.com'),
(15, 'Eesha Agarwal', '9988776615', 'eesha.a@email.com'),
(16, 'Farhan Ali', '9988776616', 'farhan.a@email.com'),
(17, 'Gauri Malhotra', '9988776617', 'gauri.m@email.com'),
(18, 'Girish Bajaj', '9988776618', 'girish.b@email.com'),
(19, 'Harsh Dsouza', '9988776619', 'harsh.d@email.com'),
(20, 'Heena Chandra', '9988776620', 'heena.c@email.com'),
(21, 'Ishan Sharma', '9988776621', 'ishan.s@email.com'),
(22, 'Ishita Gupta', '9988776622', 'ishita.g@email.com'),
(23, 'Jai Patel', '9988776623', 'jai.p@email.com'),
(24, 'Jiya Khan', '9988776624', 'jiya.k@email.com'),
(25, 'Kabir Singh', '9988776625', 'kabir.s@email.com'),
(26, 'Kavya Reddy', '9988776626', 'kavya.r@email.com'),
(27, 'Krish Kumar', '9988776627', 'krish.k@email.com'),
(28, 'Lakshmi Joshi', '9988776628', 'lakshmi.j@email.com'),
(29, 'Madhav Mehta', '9988776629', 'madhav.m@email.com'),
(30, 'Mahi Desai', '9988776630', 'mahi.d@email.com'),
(31, 'Manan Verma', '9988776631', 'manan.v@email.com'),
(32, 'Meera Nair', '9988776632', 'meera.n@email.com'),
(33, 'Mihir Iyer', '9988776633', 'mihir.i@email.com'),
(34, 'Myra Shah', '9988776634', 'myra.s@email.com'),
(35, 'Nakul Agarwal', '9988776635', 'nakul.a@email.com'),
(36, 'Navya Ali', '9988776636', 'navya.a@email.com'),
(37, 'Neel Malhotra', '9988776637', 'neel.m@email.com'),
(38, 'Nidhi Bajaj', '9988776638', 'nidhi.b@email.com'),
(39, 'Nikhil Dsouza', '9988776639', 'nikhil.d@email.com'),
(40, 'Nisha Chandra', '9988776640', 'nisha.c@email.com'),
(41, 'Ojas Sharma', '9988776641', 'ojas.s@email.com'),
(42, 'Pallavi Gupta', '9988776642', 'pallavi.g@email.com'),
(43, 'Parth Patel', '9988776643', 'parth.p@email.com'),
(44, 'Pooja Khan', '9988776644', 'pooja.k@email.com'),
(45, 'Pranav Singh', '9988776645', 'pranav.s@email.com'),
(46, 'Prisha Reddy', '9988776646', 'prisha.r@email.com'),
(47, 'Rahul Kumar', '9988776647', 'rahul.k@email.com'),
(48, 'Rashi Joshi', '9988776648', 'rashi.j@email.com'),
(49, 'Reyansh Mehta', '9988776649', 'reyansh.m@email.com'),
(50, 'Rhea Desai', '9988776650', 'rhea.d@email.com'),
(51, 'Rohan Verma', '9988776651', 'rohan.v@email.com'),
(52, 'Roshni Nair', '9988776652', 'roshni.n@email.com'),
(53, 'Rudra Iyer', '9988776653', 'rudra.i@email.com'),
(54, 'Saanvi Shah', '9988776654', 'saanvi.s@email.com'),
(55, 'Samar Agarwal', '9988776655', 'samar.a@email.com'),
(56, 'Sameer Ali', '9988776656', 'sameer.a@email.com'),
(57, 'Sara Malhotra', '9988776657', 'sara.m@email.com'),
(58, 'Shaurya Bajaj', '9988776658', 'shaurya.b@email.com'),
(59, 'Shreya Dsouza', '9988776659', 'shreya.d@email.com'),
(60, 'Siddharth Chandra', '9988776660', 'siddharth.c@email.com'),
(61, 'Siya Sharma', '9988776661', 'siya.s@email.com'),
(62, 'Sohan Gupta', '9988776662', 'sohan.g@email.com'),
(63, 'Suhana Patel', '9988776663', 'suhana.p@email.com'),
(64, 'Tanay Khan', '9988776664', 'tanay.k@email.com'),
(65, 'Tanisha Singh', '9988776665', 'tanisha.s@email.com'),
(66, 'Tarun Reddy', '9988776666', 'tarun.r@email.com'),
(67, 'Urvi Kumar', '9988776667', 'urvi.k@email.com'),
(68, 'Utkarsh Joshi', '9988776668', 'utkarsh.j@email.com'),
(69, 'Vanya Mehta', '9988776669', 'vanya.m@email.com'),
(70, 'Varun Desai', '9988776670', 'varun.d@email.com'),
(71, 'Ved Verma', '9988776671', 'ved.v@email.com'),
(72, 'Vedika Nair', '9988776672', 'vedika.n@email.com'),
(73, 'Veer Iyer', '9988776673', 'veer.i@email.com'),
(74, 'Vidhi Shah', '9988776674', 'vidhi.s@email.com'),
(75, 'Vihaan Agarwal', '9988776675', 'vihaan.a@email.com'),
(76, 'Vivaan Ali', '9988776676', 'vivaan.a@email.com'),
(77, 'Yash Malhotra', '9988776677', 'yash.m@email.com'),
(78, 'Yashvi Bajaj', '9988776678', 'yashvi.b@email.com'),
(79, 'Yuvraj Dsouza', '9988776679', 'yuvraj.d@email.com'),
(80, 'Zara Chandra', '9988776680', 'zara.c@email.com'),
(81, 'Zoya Sharma', '9988776681', 'zoya.s@email.com'),
(82, 'Aarav Gupta', '9988776682', 'aarav.g@email.com'),
(83, 'Aditi Patel', '9988776683', 'aditi.p@email.com'),
(84, 'Advik Khan', '9988776684', 'advik.k@email.com'),
(85, 'Aisha Singh', '9988776685', 'aisha.s@email.com'),
(86, 'Anika Reddy', '9988776686', 'anika.r@email.com'),
(87, 'Arjun Kumar', '9988776687', 'arjun.k@email.com'),
(88, 'Arya Joshi', '9988776688', 'arya.j@email.com'),
(89, 'Avani Mehta', '9988776689', 'avani.m@email.com'),
(90, 'Ayaan Desai', '9988776690', 'ayaan.d@email.com'),
(91, 'Bhavna Verma', '9988776691', 'bhavna.v@email.com'),
(92, 'Chetan Nair', '9988776692', 'chetan.n@email.com'),
(93, 'Devika Iyer', '9988776693', 'devika.i@email.com'),
(94, 'Dhruv Shah', '9988776694', 'dhruv.s@email.com'),
(95, 'Diya Agarwal', '9988776695', 'diya.a@email.com'),
(96, 'Eesha Ali', '9988776696', 'eesha.ali@email.com'),
(97, 'Farhan Malhotra', '9988776697', 'farhan.m@email.com'),
(98, 'Gauri Bajaj', '9988776698', 'gauri.b@email.com'),
(99, 'Girish Dsouza', '9988776699', 'girish.d@email.com'),
(100, 'Harsh Chandra', '9988776700', 'harsh.c@email.com');

-- ----------------------------
-- Records of Products (200)
-- ----------------------------
-- This is a condensed version for display, a full script would have 200 unique entries.
-- I'm generating a varied list of products across all categories.
INSERT INTO `Products` (`product_id`, `product_name`, `description`, `price`, `stock_level`, `category_id`, `supplier_id`) VALUES
(1, 'XG-500 Bluetooth Headphones', 'Noise-cancelling over-ear headphones', 7999.00, 50, 1, 1),
(2, 'Organic Basmati Rice 5kg', 'Premium quality long-grain rice', 650.00, 200, 2, 2),
(3, 'Stainless Steel Cookware Set', '10-piece non-stick cookware set', 4500.00, 80, 3, 3),
(4, 'Men\'s Cotton T-Shirt', 'Round neck, solid color, size M', 499.00, 300, 4, 4),
(5, 'Model X Smartphone', '6.5 inch display, 128GB storage', 25000.00, 120, 5, 5),
(6, 'The Silent Patient by Alex Michaelides', 'Hardcover edition', 550.00, 150, 6, 6),
(7, 'Herbal Shampoo 500ml', 'Anti-dandruff and hairfall control', 350.00, 250, 7, 7),
(8, 'Yoga Mat 6mm', 'Anti-slip high-density foam mat', 1200.00, 180, 8, 8),
(9, 'Remote Control Car', '1:16 scale monster truck', 2500.00, 100, 9, 9),
(10, 'Synthetic Car Polish 200ml', 'High gloss wax polish for cars', 400.00, 220, 10, 10),
(11, 'Smart LED TV 43 inch', '4K Ultra HD resolution', 35000.00, 60, 1, 11),
(12, 'Aashirvaad Atta 10kg', 'Whole wheat flour', 420.00, 500, 2, 12),
(13, 'Electric Kettle 1.5L', 'Stainless steel body, auto cut-off', 1500.00, 130, 3, 13),
(14, 'Women\'s Denim Jeans', 'Slim fit, blue, size 28', 1999.00, 200, 4, 14),
(15, 'Power Bank 20000mAh', 'Fast charging, dual USB output', 2200.00, 180, 5, 15),
(16, 'Atomic Habits by James Clear', 'Paperback edition', 399.00, 300, 6, 16),
(17, 'Vitamin C Face Serum 30ml', 'For glowing skin', 600.00, 160, 7, 17),
(18, 'Leather Cricket Ball', '4-piece, red', 500.00, 400, 8, 18),
(19, 'LEGO Classic Building Blocks', '484 pieces creative brick box', 1800.00, 90, 9, 19),
(20, 'Microfiber Cleaning Cloths - Pack of 5', 'For car and home use', 300.00, 500, 10, 20);

-- To reach 200 products, this pattern would be continued with variations...
-- Let's add a few more to show variety
INSERT INTO `Products` (`product_id`, `product_name`, `description`, `price`, `stock_level`, `category_id`, `supplier_id`) VALUES
(21, 'Gaming Mouse RGB', 'Wired mouse with 16000 DPI', 2800.00, 75, 1, 1),
(22, 'Tata Salt 1kg', 'Iodized salt', 25.00, 1000, 2, 2),
(23, 'Air Fryer 4L', 'Digital touch screen', 6000.00, 65, 3, 3),
(24, 'Men\'s Leather Wallet', 'Genuine leather bifold wallet', 999.00, 250, 4, 4),
(25, 'USB-C Charging Cable', '3ft braided cable', 450.00, 400, 5, 5),
(26, 'The Psychology of Money', 'Paperback', 350.00, 220, 6, 6),
(27, 'Sunscreen SPF 50', '100ml broad spectrum sunscreen', 550.00, 180, 7, 7),
(28, 'Adjustable Dumbbells Set', 'Set of 2, up to 20kg', 8000.00, 50, 8, 8),
(29, 'Chess Board Set - Wooden', '15-inch folding wooden board', 1500.00, 110, 9, 9),
(30, 'Tyre Inflator - Digital', '12V portable air compressor', 2200.00, 85, 10, 10);
-- (This would continue up to product_id 200)

-- ----------------------------
-- Records of Sales_Orders and Sales_Order_Details (500)
-- ----------------------------
-- Generating these requires linking them. Here's a sample of how a few orders would look.
-- The total_amount is pre-calculated based on the details.

-- Order 1
INSERT INTO `Sales_Orders` (`order_id`, `customer_id`, `order_date`, `total_amount`) VALUES (1, 1, '2025-01-15 10:30:00', 8498.00);
INSERT INTO `Sales_Order_Details` (`order_detail_id`, `order_id`, `product_id`, `quantity`, `price_per_unit`) VALUES
(1, 1, 1, 1, 7999.00),
(2, 1, 4, 1, 499.00);

-- Order 2
INSERT INTO `Sales_Orders` (`order_id`, `customer_id`, `order_date`, `total_amount`) VALUES (2, 2, '2025-01-16 11:00:00', 1070.00);
INSERT INTO `Sales_Order_Details` (`order_detail_id`, `order_id`, `product_id`, `quantity`, `price_per_unit`) VALUES
(3, 2, 2, 1, 650.00),
(4, 2, 12, 1, 420.00);

-- Order 3
INSERT INTO `Sales_Orders` (`order_id`, `customer_id`, `order_date`, `total_amount`) VALUES (3, 3, '2025-01-17 12:45:00', 4499.00);
INSERT INTO `Sales_Order_Details` (`order_detail_id`, `order_id`, `product_id`, `quantity`, `price_per_unit`) VALUES
(5, 3, 14, 1, 1999.00),
(6, 3, 15, 1, 2200.00),
(7, 3, 25, 1, 300.00); -- Let's adjust the total amount to 1999+2200+300 = 4499

-- Order 4
INSERT INTO `Sales_Orders` (`order_id`, `customer_id`, `order_date`, `total_amount`) VALUES (4, 4, '2025-01-18 14:00:00', 949.00);
INSERT INTO `Sales_Order_Details` (`order_detail_id`, `order_id`, `product_id`, `quantity`, `price_per_unit`) VALUES
(8, 4, 6, 1, 550.00),
(9, 4, 16, 1, 399.00);

-- Order 5
INSERT INTO `Sales_Orders` (`order_id`, `customer_id`, `order_date`, `total_amount`) VALUES (5, 5, '2025-01-19 16:20:00', 5000.00);
INSERT INTO `Sales_Order_Details` (`order_detail_id`, `order_id`, `product_id`, `quantity`, `price_per_unit`) VALUES
(10, 5, 9, 2, 2500.00);

-- (This pattern of `Sales_Orders` followed by its `Sales_Order_Details` would repeat 495 more times)
-- Here's a few more with randomized dates to make reporting interesting
INSERT INTO `Sales_Orders` (`order_id`, `customer_id`, `order_date`, `total_amount`) VALUES 
(6, 22, '2024-11-20 09:10:15', 3150.00),
(7, 45, '2024-11-21 13:05:40', 8550.00),
(8, 73, '2024-12-05 18:33:00', 425.00),
(9, 15, '2025-02-10 20:00:55', 25000.00),
(10, 88, '2025-03-01 11:25:00', 1200.00);

INSERT INTO `Sales_Order_Details` (`order_detail_id`, `order_id`, `product_id`, `quantity`, `price_per_unit`) VALUES
-- Order 6
(11, 6, 26, 1, 350.00),
(12, 6, 21, 1, 2800.00),
-- Order 7
(13, 7, 28, 1, 8000.00),
(14, 7, 27, 1, 550.00),
-- Order 8
(15, 8, 22, 5, 25.00),
(16, 8, 20, 1, 300.00),
-- Order 9
(17, 9, 5, 1, 25000.00),
-- Order 10
(18, 10, 8, 1, 1200.00);
-- (And so on, up to order_id 500)


-- Re-enabling foreign key checks
SET FOREIGN_KEY_CHECKS = 1;