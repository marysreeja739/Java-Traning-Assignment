
USE RetailInventory;

INSERT INTO Supplier VALUES
('S01','SoundWorld','9876511001'),
('S02','GadgetHub','9876511002'),
('S03','ComfortZone','9876511003'),
('S04','BagWorld','9876511004'),
('S05','HomeStyle','9876511005'),
('S06','TechPoint','9876511006'),
('S07','OfficeMart','9876511007'),
('S08','PowerHouse','9876511008'),
('S09','DailyGoods','9876511009'),
('S10','SmartStore','9876511010');

INSERT INTO Warehouse (Warehouse) VALUES
('Chennai'),('Madurai'),('Coimbatore'),
('Trichy'),('Salem'),('Tirunelveli'),
('Erode'),('Vellore'),('Thanjavur'),('Dindigul');

INSERT INTO Product VALUES
('P501','Bluetooth Speaker','Electronics','S01',10),
('P502','Smart Watch','Electronics','S02',8),
('P503','Office Chair','Furniture','S03',5),
('P504','Study Table','Furniture','S03',4),
('P505','Power Bank','Accessories','S02',10),
('P506','Backpack','Accessories','S04',10),
('P507','Wall Clock','Home Decor','S05',8),
('P508','Wireless Mouse','Electronics','S06',12),
('P509','Office Lamp','Home Decor','S07',6),
('P510','Electric Iron','Appliances','S08',7);

INSERT INTO Inventory_Stock VALUES
('P501',1,30),('P501',2,20),
('P502',1,25),('P503',2,15),
('P503',3,10),('P504',1,12),
('P505',1,40),('P505',3,15),
('P506',2,35),('P507',1,20),
('P507',2,15),('P508',4,25),
('P508',5,18),('P509',6,30),
('P509',7,12),('P510',8,22),
('P510',9,16),('P502',3,10),
('P504',4,8),('P506',5,20);
