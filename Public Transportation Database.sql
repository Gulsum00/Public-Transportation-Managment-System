DROP DATABASE IF EXISTS public_transportation_database;

CREATE DATABASE public_transportation_database 
CHARACTER SET utf8mb4 
COLLATE utf8mb4_turkish_ci;

USE public_transportation_database;

CREATE TABLE Passenger (
    passenger_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    phone VARCHAR(20) UNIQUE,
    email VARCHAR(100) UNIQUE NOT NULL
);

INSERT INTO Passenger 
VALUES
(1,'Ahmet','Yılmaz','05315550001','ahmet1@mail.com'),
(2,'Mehmet','Kara','05315550002','mehmet2@mail.com'),
(3,'Ayşe','Demir','05315550003','ayse3@mail.com'),
(4,'Elif','Çetin','05315550004','elif4@mail.com'),
(5,'Can','Aydın','05315550005','can5@mail.com'),
(6,'Ece','Bilgin','05315550006','ece6@mail.com'),
(7,'Mert','Koç','05315550007','mert7@mail.com'),
(8,'Deniz','Öztürk','05315550008','deniz8@mail.com'),
(9,'Zeynep','Sağlam','05315550009','zeynep9@mail.com'),
(10,'Kerem','Şahin','05315550010','kerem10@mail.com'),
(11,'Yasemin','Toprak','05315550011','yasemin11@mail.com'),
(12,'Seda','Acar','05315550012','seda12@mail.com'),
(13,'Baran','Yüce','05315550013','baran13@mail.com'),
(14,'Selin','Durmaz','05315550014','selin14@mail.com'),
(15,'Yiğit','Ersoy','05315550015','yigit15@mail.com'),
(16,'Burak','Aslan','05315550016','burak16@mail.com'),
(17,'Melisa','Göçer','05315550017','melisa17@mail.com'),
(18,'Hakan','Uslu','05315550018','hakan18@mail.com'),
(19,'Kaan','Yener','05315550019','kaan19@mail.com'),
(20,'Derya','Gür','05315550020','derya20@mail.com'),
(21,'Naz','Altun','05315550021','naz21@mail.com'),
(22,'Ömer','Kalkan','05315550022','omer22@mail.com'),
(23,'Buse','Kar','05315550023','buse23@mail.com'),
(24,'Eren','Tuna','05315550024','eren24@mail.com'),
(25,'Gökçe','Sarı','05315550025','gokce25@mail.com'),
(26,'Ceyda','Erin','05315550026','ceyda26@mail.com'),
(27,'Levent','Solak','05315550027','levent27@mail.com'),
(28,'Sinem','Öz','05315550028','sinem28@mail.com'),
(29,'Umut','Arda','05315550029','umut29@mail.com'),
(30,'Nisa','Korkmaz','05315550030','nisa30@mail.com'),
(31,'Harun','Göktürk','05315550031','harun31@mail.com'),
(32,'Hilal','Kaya','05315550032','hilal32@mail.com'),
(33,'Tolga','Sönmez','05315550033','tolga33@mail.com'),
(34,'Aslı','Gönen','05315550034','asli34@mail.com'),
(35,'Fırat','Temiz','05315550035','firat35@mail.com'),
(36,'Çiğdem','Bora','05315550036','cigdem36@mail.com'),
(37,'Samet','Çelik','05315550037','samet37@mail.com'),
(38,'Eylül','Özer','05315550038','eylul38@mail.com'),
(39,'Mustafa','Avcı','05315550039','mustafa39@mail.com'),
(40,'Arda','Bulut','05315550040','arda40@mail.com'),
(41,'Sude','Tamer','05315550041','sude41@mail.com'),
(42,'Yunus','Kuş','05315550042','yunus42@mail.com'),
(43,'Emine','Güler','05315550043','emine43@mail.com'),
(44,'Oğuz','Baran','05315550044','oguz44@mail.com'),
(45,'Tuğçe','Uçar','05315550045','tugce45@mail.com'),
(46,'Batuhan','Demirtaş','05315550046','batuhan46@mail.com'),
(47,'Doğa','Arı','05315550047','doga47@mail.com'),
(48,'İpek','Yıldız','05315550048','ipek48@mail.com'),
(49,'Koray','Çoban','05315550049','koray49@mail.com'),
(50,'Berfin','Aksoy','05315550050','berfin50@mail.com');

CREATE TABLE Card (
    card_id INT PRIMARY KEY,
    passenger_id INT UNIQUE NOT NULL,
    card_type VARCHAR(30) NOT NULL,
    balance DECIMAL(10,2) DEFAULT 0 CHECK (balance >= 0),
    status VARCHAR(20) NOT NULL
        CHECK (status IN ('Active','Blocked','Expired')),
    FOREIGN KEY (passenger_id) REFERENCES Passenger(passenger_id)
);

INSERT INTO Card 
VALUES
(1, 1, 'Student', 42.50, 'Active'),
(2, 2, 'FullFare', 120.00, 'Active'),
(3, 3, 'Student', 18.25, 'Active'),
(4, 4, 'Senior', 0.00, 'Active'),
(5, 5, 'FullFare', 250.40, 'Active'),
(6, 6, 'BlueCard', 0.00, 'Expired'),
(7, 7, 'MonthlyPass', 430.00, 'Active'),
(8, 8, 'Teacher', 75.80, 'Active'),
(9, 9, 'Student', 12.60, 'Active'),
(10, 10, 'FullFare', 98.00, 'Active'),
(11, 11, 'FullFare', 35.20, 'Active'),
(12, 12, 'Student', 55.00, 'Active'),
(13, 13, 'Senior', 0.00, 'Active'),
(14, 14, 'Teacher', 140.75, 'Active'),
(15, 15, 'Social', 12.00, 'Expired'),
(16, 16, 'MonthlyPass', 450.00, 'Active'),
(17, 17, 'Student', 8.40, 'Active'),
(18, 18, 'FullFare', 200.00, 'Active'),
(19, 19, 'Teacher', 64.90, 'Active'),
(20, 20, 'BlueCard', 0.00, 'Active'),
(21, 21, 'Student', 33.70, 'Active'),
(22, 22, 'FullFare', 285.10, 'Active'),
(23, 23, 'Senior', 0.00, 'Active'),
(24, 24, 'Teacher', 120.00, 'Active'),
(25, 25, 'Social', 5.00, 'Blocked'),
(26, 26, 'MonthlyPass', 500.00, 'Active'),
(27, 27, 'Student', 15.00, 'Active'),
(28, 28, 'FullFare', 99.99, 'Active'),
(29, 29, 'Teacher', 44.50, 'Active'),
(30, 30, 'BlueCard', 0.00, 'Expired'),
(31, 31, 'FullFare', 150.20, 'Active'),
(32, 32, 'Student', 21.90, 'Active'),
(33, 33, 'Teacher', 65.00, 'Active'),
(34, 34, 'FullFare', 330.00, 'Active'),
(35, 35, 'Senior', 0.00, 'Active'),
(36, 36, 'Social', 14.00, 'Active'),
(37, 37, 'FullFare', 72.10, 'Active'),
(38, 38, 'MonthlyPass', 430.00, 'Active'),
(39, 39, 'Student', 9.50, 'Active'),
(40, 40, 'Teacher', 130.75, 'Active'),
(41, 41, 'Student', 17.20, 'Active'),
(42, 42, 'FullFare', 210.00, 'Active'),
(43, 43, 'BlueCard', 0.00, 'Blocked'),
(44, 44, 'Social', 6.80, 'Active'),
(45, 45, 'Teacher', 99.00, 'Active'),
(46, 46, 'FullFare', 188.00, 'Active'),
(47, 47, 'Student', 4.50, 'Active'),
(48, 48, 'MonthlyPass', 450.00, 'Active'),
(49, 49, 'Senior', 0.00, 'Active'),
(50, 50, 'FullFare', 320.00, 'Active');

CREATE TABLE Vehicle (
    vehicle_id INT PRIMARY KEY,
    vehicle_type VARCHAR(30) NOT NULL,
    capacity INT NOT NULL CHECK (capacity > 0),
    status VARCHAR(30) NOT NULL
        CHECK (status IN ('Active','In Maintenance','Out of Service'))
);

INSERT INTO Vehicle 
VALUES
(1, 'Metro Train', 1200, 'Active'),
(2, 'Metro Train', 1200, 'Active'),
(3, 'Metro Train', 1200, 'Active'),
(4, 'Metro Train', 1200, 'In Maintenance'),
(5, 'Metro Train', 1200, 'Active'),
(6, 'Metro Train', 1200, 'Active'),
(7, 'Metro Train', 1200, 'Active'),
(8, 'Metro Train', 1200, 'Active'),
(9, 'Metro Train', 1200, 'Out of Service'),
(10, 'Metro Train', 1200, 'Active'),
(11, 'Tram', 300, 'Active'),
(12, 'Tram', 300, 'Active'),
(13, 'Tram', 300, 'In Maintenance'),
(14, 'Tram', 300, 'Active'),
(15, 'Tram', 300, 'Out of Service'),
(16, 'Metro Train', 1200, 'Active'),
(17, 'Metro Train', 1200, 'In Maintenance'),
(18, 'Metro Train', 1200, 'Active'),
(19, 'Metro Train', 1200, 'Active'),
(20, 'Metro Train', 1200, 'Active'),
(21, 'Bus', 90, 'Active'),
(22, 'Bus', 90, 'Active'),
(23, 'Bus', 90, 'In Maintenance'),
(24, 'Bus', 90, 'Active'),
(25, 'Bus', 90, 'Out of Service'),
(26, 'Bus', 90, 'Active'),
(27, 'Bus', 90, 'Active'),
(28, 'Bus', 90, 'Active'),
(29, 'Bus', 90, 'In Maintenance'),
(30, 'Bus', 90, 'Active'),
(31, 'Maintenance Wagon', 40, 'Active'),
(32, 'Maintenance Wagon', 40, 'In Maintenance'),
(33, 'Maintenance Wagon', 40, 'Active'),
(34, 'Maintenance Wagon', 40, 'Out of Service'),
(35, 'Maintenance Wagon', 40, 'Active'),
(36, 'Emergency Wagon', 50, 'Active'),
(37, 'Emergency Wagon', 50, 'Active'),
(38, 'Emergency Wagon', 50, 'In Maintenance'),
(39, 'Emergency Wagon', 50, 'Active'),
(40, 'Emergency Wagon', 50, 'Out of Service'),
(41, 'Metro Train', 1200, 'Active'),
(42, 'Metro Train', 1200, 'Active'),
(43, 'Metro Train', 1200, 'In Maintenance'),
(44, 'Metro Train', 1200, 'Active'),
(45, 'Metro Train', 1200, 'Active'),
(46, 'Tram', 300, 'Active'),
(47, 'Tram', 300, 'Active'),
(48, 'Tram', 300, 'In Maintenance'),
(49, 'Tram', 300, 'Active'),
(50, 'Tram', 300, 'Active');

CREATE TABLE Driver (
    driver_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    hire_date DATE NOT NULL,
    license_type VARCHAR(30) NOT NULL
        CHECK (license_type IN ('Metro License','Tram License','Bus License','Maintenance License'))
);

INSERT INTO Driver 
VALUES
(1, 'Ahmet', 'Yılmaz', '2018-04-12', 'Metro License'),
(2, 'Mehmet', 'Kaya', '2019-06-05', 'Metro License'),
(3, 'Ayşe', 'Demir', '2017-03-22', 'Metro License'),
(4, 'Fatma', 'Öztürk', '2020-01-15', 'Metro License'),
(5, 'Emre', 'Koç', '2016-11-30', 'Metro License'),
(6, 'Can', 'Akar', '2018-07-19', 'Tram License'),
(7, 'Elif', 'Şahin', '2019-02-14', 'Tram License'),
(8, 'Burak', 'Sezer', '2021-09-10', 'Tram License'),
(9, 'Gamze', 'Arslan', '2020-05-06', 'Tram License'),
(10, 'Deniz', 'Bulut', '2016-12-01', 'Tram License'),
(11, 'Hakan', 'Çelik', '2017-10-18', 'Metro License'),
(12, 'Gizem', 'Aydın', '2022-03-27', 'Metro License'),
(13, 'Kerem', 'Kocabaş', '2018-08-04', 'Metro License'),
(14, 'Buse', 'Ergen', '2019-11-22', 'Metro License'),
(15, 'Serkan', 'Topal', '2015-06-09', 'Metro License'),
(16, 'Merve', 'Kurt', '2018-02-18', 'Bus License'),
(17, 'Onur', 'Yıldız', '2020-10-07', 'Bus License'),
(18, 'Eda', 'Taş', '2021-01-28', 'Bus License'),
(19, 'Yusuf', 'Erol', '2016-03-16', 'Bus License'),
(20, 'Nur', 'Acar', '2017-09-25', 'Bus License'),
(21, 'Pelin', 'Sarı', '2022-04-11', 'Metro License'),
(22, 'Tolga', 'Çakır', '2020-06-30', 'Metro License'),
(23, 'Zeynep', 'Kara', '2021-07-12', 'Metro License'),
(24, 'Ali', 'Kalkan', '2019-08-19', 'Metro License'),
(25, 'Seda', 'Ersoy', '2017-11-08', 'Metro License'),
(26, 'Cem', 'Dağ', '2018-03-02', 'Maintenance License'),
(27, 'Sibel', 'Bozkurt', '2019-12-14', 'Maintenance License'),
(28, 'Arda', 'Gökmen', '2021-05-20', 'Maintenance License'),
(29, 'Melisa', 'Ergin', '2020-01-09', 'Maintenance License'),
(30, 'Umut', 'Özer', '2016-05-27', 'Maintenance License'),
(31, 'Berk', 'Tuna', '2018-09-11', 'Metro License'),
(32, 'Tuğçe', 'Sevim', '2022-02-23', 'Metro License'),
(33, 'Ozan', 'Kılınç', '2019-04-15', 'Metro License'),
(34, 'Hazal', 'Türkmen', '2017-07-03', 'Metro License'),
(35, 'Furkan', 'Uzun', '2021-11-29', 'Metro License'),
(36, 'Sinem', 'Başar', '2019-06-19', 'Tram License'),
(37, 'Kaan', 'Polat', '2020-08-30', 'Tram License'),
(38, 'Derya', 'Gür', '2018-01-17', 'Tram License'),
(39, 'Volkan', 'Duman', '2016-10-10', 'Tram License'),
(40, 'Aslı', 'Türkmen', '2022-07-05', 'Tram License'),
(41, 'İrem', 'Koçak', '2017-03-14', 'Bus License'),
(42, 'Batuhan', 'Alp', '2016-04-09', 'Bus License'),
(43, 'Selin', 'Karaca', '2019-01-22', 'Bus License'),
(44, 'Yunus', 'Dikmen', '2020-09-18', 'Bus License'),
(45, 'Esra', 'Küçük', '2021-12-12', 'Bus License'),
(46, 'Mert', 'Altun', '2018-11-15', 'Metro License'),
(47, 'Cansu', 'Özdemir', '2019-05-01', 'Metro License'),
(48, 'Halil', 'Sönmez', '2021-03-19', 'Metro License'),
(49, 'Berfin', 'Arı', '2016-08-07', 'Metro License'),
(50, 'Tolga', 'Gören', '2020-10-28', 'Metro License');

CREATE TABLE Route (
    route_id INT PRIMARY KEY,
    route_name VARCHAR(50) UNIQUE NOT NULL,
    start_point VARCHAR(100) NOT NULL,
    end_point VARCHAR(100) NOT NULL
);

INSERT INTO Route
 VALUES
(1, 'M1A', 'Yenikapı', 'Atatürk Havalimanı'),
(2, 'M1B', 'Yenikapı', 'Kirazlı'),
(3, 'M2', 'Yenikapı', 'Hacıosman'),
(4, 'M3', 'Kirazlı', 'Olimpiyat'),
(5, 'M4', 'Kadıköy', 'Sabiha Gökçen'),
(6, 'M5', 'Üsküdar', 'Çekmeköy'),
(7, 'M6', 'Levent', 'Boğaziçi Üni.'),
(8, 'M7', 'Mecidiyeköy', 'Mahmutbey'),
(9, 'M8', 'Bostancı', 'Parseller'),
(10, 'M9', 'Ataköy', 'Olimpiyat'),
(11, 'T1', 'Kabataş', 'Bağcılar'),
(12, 'T3', 'Kadıköy', 'Moda'),
(13, 'T4', 'Topkapı', 'Mescid-i Selam'),
(14, 'T5', 'Eminönü', 'Alibeyköy'),
(15, 'F1', 'Taksim', 'Kabataş'),
(16, 'F4', 'Hisarüstü', 'Aşiyan'),
(17, 'TF1', 'Maçka', 'Taşkışla'),
(18, 'M1A-Short', 'Yenikapı', 'Esenler'),
(19, 'M1A-Night', 'Yenikapı', 'Atatürk Havalimanı'),
(20, 'M1B-Ring', 'Kirazlı', 'Bağcılar'),
(21, 'M2-NorthExpress', 'Taksim', 'Hacıosman'),
(22, 'M2-SouthExpress', 'Yenikapı', 'Şişli-Mecidiyeköy'),
(23, 'M2-Short', 'Şişli-Mecidiyeköy', '4.Levent'),
(24, 'M2-NightService', 'Taksim', 'Hacıosman'),
(25, 'M3-Industrial', 'İkitelli', 'Olimpiyat'),
(26, 'M3-Short', 'Kirazlı', 'Ziya Gökalp Mah.'),
(27, 'M3-Night', 'Kirazlı', 'Olimpiyat'),
(28, 'M4-Local', 'Kadıköy', 'Göztepe'),
(29, 'M4-Express', 'Kadıköy', 'Pendik'),
(30, 'M4-Airport', 'Pendik', 'Sabiha Gökçen'),
(31, 'M4-NightService', 'Kadıköy', 'Tavşantepe'),
(32, 'M5-Local', 'Üsküdar', 'Altunizade'),
(33, 'M5-Express', 'Üsküdar', 'Çekmeköy'),
(34, 'M5-Night', 'Üsküdar', 'Dudullu'),
(35, 'M7-Express', 'Mecidiyeköy', 'Mahmutbey'),
(36, 'M7-Short', 'Mecidiyeköy', 'Nurtepe'),
(37, 'M7-NightService', 'Mahmutbey', 'Kağıthane'),
(38, 'T1-Express', 'Kabataş', 'Beyazıt'),
(39, 'T1-Local', 'Gülhane', 'Sirkeci'),
(40, 'T1-HistoricTour', 'Sultanahmet', 'Topkapı'),
(41, 'T3-RingExtended', 'Kadıköy', 'Moda'),
(42, 'T3-NostalgicTour', 'Kadıköy', 'Moda'),
(43, 'T4-Express', 'Topkapı', 'Mescid-i Selam'),
(44, 'T4-SchoolService', 'Topkapı', 'Rami'),
(45, 'T5-Express', 'Eminönü', 'Alibeyköy'),
(46, 'T5-Short', 'Cibali', 'Feshane'),
(47, 'T5-Night', 'Eminönü', 'Ayvansaray'),
(48, 'F1-RushHour', 'Taksim', 'Kabataş'),
(49, 'F4-Scenic', 'Aşiyan', 'Hisarüstü'),
(50, 'TF1-PeakHour', 'Taşkışla', 'Maçka');

CREATE TABLE Stop (
    stop_id INT PRIMARY KEY,
    stop_name VARCHAR(100) NOT NULL UNIQUE
);

INSERT INTO Stop 
VALUES
(1, 'Kadıköy'),
(2, 'Ayrılık Çeşmesi'),
(3, 'Acıbadem'),
(4, 'Ünalan'),
(5, 'Göztepe'),
(6, 'Yenisahra'),
(7, 'Pegasus-Kozyatağı'),
(8, 'Bostancı'),
(9, 'Küçükyalı'),
(10, 'Maltepe'),
(11, 'Huzurevi'),
(12, 'Gülsuyu'),
(13, 'Esenkent'),
(14, 'Hastane-Adliye'),
(15, 'Soğanlık'),
(16, 'Kartal'),
(17, 'Yakacık-Adnan Kahveci'),
(18, 'Pendik'),
(19, 'Tavşantepe'),
(20, 'Yenikapı'),
(21, 'Vezneciler-İstanbul Ü.'),
(22, 'Haliç'),
(23, 'Şişhane'),
(24, 'Taksim'),
(25, 'Osmanbey'),
(26, 'Şişli-Mecidiyeköy'),
(27, 'Gayrettepe'),
(28, 'Levent'),
(29, '4.Levent'),
(30, 'Sanayi Mahallesi'),
(31, 'Seyrantepe'),
(32, 'İTÜ-Ayazağa'),
(33, 'Atatürk Oto Sanayi'),
(34, 'Darüşşafaka'),
(35, 'Hacıosman'),
(36, 'Başakşehir-Metrokent'),
(37, 'Başak Konutları'),
(38, 'Siteler'),
(39, 'Turgut Özal'),
(40, 'İkitelli Sanayi'),
(41, 'İSTOÇ'),
(42, 'Mahmutbey'),
(43, 'Yenimahalle'),
(44, 'Kirazlı-Bağcılar'),
(45, 'Kirazlı-Bağcılar (M1B)'),
(46, 'Bağcılar Meydan'),
(47, 'Üçyüzlü'),
(48, 'Menderes'),
(49, 'Esenler'),
(50, 'Bağcılar');

CREATE TABLE Route_Stop (
    route_id INT,
    stop_id INT,
    stop_order INT NOT NULL CHECK (stop_order > 0),
    PRIMARY KEY (route_id, stop_id),
    FOREIGN KEY (route_id) REFERENCES Route(route_id),
    FOREIGN KEY (stop_id) REFERENCES Stop(stop_id)
);
INSERT INTO Route_Stop 
VALUES
(5, 1, 1),
(5, 2, 2),
(5, 3, 3),
(5, 4, 4),
(5, 5, 5),
(3, 20, 1),
(3, 21, 2),
(3, 22, 3),
(3, 23, 4),
(3, 24, 5),
(6, 25, 1),
(6, 26, 2),
(6, 27, 3),
(6, 28, 4),
(6, 29, 5),
(8, 26, 1),
(8, 30, 2),
(8, 31, 3),
(8, 32, 4),
(8, 33, 5),
(11, 24, 1),
(11, 23, 2),
(11, 22, 3),
(11, 21, 4),
(11, 20, 5),
(14, 22, 1),
(14, 23, 2),
(14, 24, 3),
(14, 25, 4),
(14, 26, 5),
(29, 1, 1),
(29, 7, 2),
(29, 8, 3),
(29, 15, 4),
(29, 18, 5),
(21, 24, 1),
(21, 25, 2),
(21, 26, 3),
(21, 27, 4),
(21, 28, 5),
(18, 20, 1),
(18, 24, 2),
(18, 48, 3),
(18, 50, 4),
(18, 16, 5);

CREATE TABLE Trip (
    trip_id INT PRIMARY KEY,
    route_id INT NOT NULL,
    vehicle_id INT NOT NULL,
    driver_id INT NOT NULL,
    departure_time DATETIME NOT NULL,
    arrival_time DATETIME NOT NULL,
    CHECK (arrival_time > departure_time),
    FOREIGN KEY (route_id) REFERENCES Route(route_id),
    FOREIGN KEY (vehicle_id) REFERENCES Vehicle(vehicle_id),
    FOREIGN KEY (driver_id) REFERENCES Driver(driver_id)
);

INSERT INTO Trip 
VALUES
(1, 5, 3, 1, '2025-01-10 07:00', '2025-01-10 07:29'),
(2, 5, 12, 6, '2025-01-10 07:15', '2025-01-10 07:44'),
(3, 5, 8, 7, '2025-01-10 07:30', '2025-01-10 07:59'),
(4, 5, 10, 8, '2025-01-10 08:00', '2025-01-10 08:29'),
(5, 5, 18, 11, '2025-01-10 08:30', '2025-01-10 08:59'),
(6, 5, 21, 16, '2025-01-10 09:00', '2025-01-10 09:29'),
(7, 5, 25, 41, '2025-01-10 09:30', '2025-01-10 09:59'),
(11, 3, 6, 1, '2025-01-10 07:05', '2025-01-10 07:36'),
(12, 3, 14, 11, '2025-01-10 07:20', '2025-01-10 07:51'),
(13, 3, 9, 12, '2025-01-10 07:35', '2025-01-10 08:06'),
(14, 3, 17, 13, '2025-01-10 08:00', '2025-01-10 08:31'),
(21, 6, 5, 1, '2025-01-10 07:10', '2025-01-10 07:37'),
(22, 6, 7, 6, '2025-01-10 07:30', '2025-01-10 07:57'),
(23, 6, 15, 7, '2025-01-10 07:50', '2025-01-10 08:17'),
(31, 8, 11, 6, '2025-01-10 07:00', '2025-01-10 07:32'),
(32, 8, 13, 7, '2025-01-10 07:20', '2025-01-10 07:52'),
(33, 8, 16, 1, '2025-01-10 07:40', '2025-01-10 08:12'),
(41, 11, 4, 1, '2025-01-10 07:10', '2025-01-10 07:38'),
(42, 11, 6, 7, '2025-01-10 07:30', '2025-01-10 07:58'),
(46, 14, 7, 7, '2025-01-10 07:05', '2025-01-10 07:33'),
(47, 14, 15, 8, '2025-01-10 07:25', '2025-01-10 07:53');

CREATE TABLE Tap (
    tap_id INT PRIMARY KEY,
    card_id INT NOT NULL,
    trip_id INT NOT NULL,
    tap_name VARCHAR(100) NOT NULL,
    tap_type VARCHAR(10) NOT NULL
        CHECK (tap_type IN ('IN','OUT')),
    FOREIGN KEY (card_id) REFERENCES Card(card_id),
    FOREIGN KEY (trip_id) REFERENCES Trip(trip_id)
);

INSERT INTO Tap
 VALUES
(1, 1, 1, 'Kadıköy', 'IN'),
(2, 2, 2, 'Ayrılık Çeşmesi', 'IN'),
(3, 3, 3, 'Acıbadem', 'OUT'),
(4, 4, 4, 'Ünalan', 'IN'),
(5, 5, 5, 'Göztepe', 'OUT'),
(6, 6, 6, 'Yenisahra', 'IN'),
(7, 7, 7, 'Kozyatağı', 'OUT'),
(11, 11, 11, 'Huzurevi', 'IN'),
(12, 12, 12, 'Gülsuyu', 'OUT'),
(13, 13, 13, 'Esenkent', 'IN'),
(14, 14, 14, 'Hastane-Adliye', 'IN'),
(21, 21, 21, 'Yenikapı', 'OUT'),
(22, 22, 22, 'Vezneciler', 'IN'),
(31, 31, 31, 'Sanayi Mahallesi', 'IN'),
(32, 32, 32, 'Seyrantepe', 'OUT'),
(41, 41, 41, 'Bulgurlu', 'IN'),
(42, 42, 42, 'Ümraniye', 'OUT');

CREATE TABLE Maintenance_Type (
    maintenance_type_id INT PRIMARY KEY,
    maintenance_name VARCHAR(50) UNIQUE NOT NULL
);

INSERT INTO Maintenance_Type 
VALUES
(1,'Oil Change'),
(2,'Engine Check'),
(3,'Brake Fix'),
(4,'Routine Check'),
(5,'Filter Replacement'),
(6,'Software Update'),
(7,'Tire Change'),
(8,'Engine Repair');


CREATE TABLE Maintenance (
    maintenance_id INT PRIMARY KEY,
    vehicle_id INT NOT NULL,
    maintenance_type_id INT NOT NULL,
    maintenance_date DATE NOT NULL,
    cost DECIMAL(10,2) NOT NULL CHECK (cost >= 0),
    FOREIGN KEY (vehicle_id) REFERENCES Vehicle(vehicle_id),
    FOREIGN KEY (maintenance_type_id) REFERENCES Maintenance_Type(maintenance_type_id)
);

INSERT INTO Maintenance 
VALUES
(1, 1, 1, '2024-01-12', 3500),
(2, 2, 2, '2024-02-05', 7200),
(3, 3, 3, '2023-11-18', 9500),
(4, 4, 4, '2024-03-22', 4500),
(5, 5, 5, '2023-09-10', 11000),
(6, 6, 6, '2024-04-02', 7500),
(7, 7, 7, '2023-12-27', 5200),
(8, 8, 8, '2024-01-19', 3800),
(9, 9, 6, '2024-02-14', 16000),
(10, 10, 5, '2024-03-11', 21000),
(11, 11, 1, '2023-08-09', 3400),
(12, 12, 2, '2024-01-08', 8200),
(13, 13, 3, '2024-02-28', 13200), 
(14, 14, 4, '2023-10-03', 5400), 
(15, 15, 5, '2024-03-17', 11500),
(16, 16, 6, '2023-11-29', 7600), 
(17, 17, 7, '2024-02-21', 4800), 
(18, 18, 8, '2023-07-16', 3700), 
(19, 19, 4, '2024-04-03', 18500),
(20, 20, 2, '2023-12-14', 22500), 
(21, 21, 1, '2023-06-05', 3000), 
(22, 22, 2, '2024-01-25', 8900), 
(23, 23, 3, '2024-02-07', 12500),
(24, 24, 4, '2023-09-19', 5100), 
(25, 25, 5, '2024-03-08', 14000),
(26, 26, 6, '2023-08-28', 7000), 
(27, 27, 7, '2024-01-14', 5600), 
(28, 28, 8, '2024-02-26', 3600), 
(29, 29, 4, '2023-11-02', 17500),
(30, 30, 6, '2024-03-30', 24000),
(31, 31, 1, '2023-12-20', 3200), 
(32, 32, 2, '2024-02-01', 9300), 
(33, 33, 3, '2023-10-14', 14200), 
(34, 34, 4, '2024-01-18', 4900), 
(35, 35, 5, '2024-03-25', 15000),
(36, 36, 6, '2023-07-11', 7100), 
(37, 37, 7, '2024-02-19', 5300), 
(38, 38, 8, '2024-03-06', 3500), 
(39, 39, 4, '2023-09-27', 16500), 
(40, 40, 3, '2024-01-29', 23000), 
(41, 41, 1, '2023-11-13', 3100), 
(42, 42, 2, '2024-02-10', 8700), 
(43, 43, 3, '2023-12-02', 13800),
(44, 44, 4, '2024-03-12', 5200), 
(45, 45, 5, '2023-10-31', 15500),
(46, 46, 6, '2024-01-03', 6900), 
(47, 47, 7, '2024-03-01', 5400), 
(48, 48, 8, '2023-06-22', 3300),
(49, 49, 1, '2024-02-23', 17200), 
(50, 50, 4, '2024-03-28', 26000); 
 
 SELECT * FROM Passenger;
 SELECT * FROM Card; 
 SELECT * FROM Vehicle; 
 SELECT * FROM Driver; 
 SELECT * FROM Route; 
 SELECT * FROM Stop; 
 SELECT * FROM Route_Stop; 
 SELECT * FROM Trip; 
 SELECT * FROM Tap; 
 SELECT * FROM Maintenance_Type; 
 SELECT * FROM Maintenance;

-- INSERT Queries
-- Insert into three different tables
INSERT INTO Passenger VALUES (51,'Ali','Deniz','05315550051','ali51@mail.com');
INSERT INTO Vehicle VALUES (51,'Bus',90,'Active');
INSERT INTO Route VALUES (51,'M10','Pendik','Tuzla');

-- Insert 5 records into the same table
INSERT INTO Stop VALUES
(51,'Pendik Merkez'),
(52,'Kaynarca'),
(53,'Tuzla İçmeler'),
(54,'Aydıntepe'),
(55,'İçmeler');

-- UPDATE Queries (Three Different Table)
UPDATE Card
SET balance = balance + 20
WHERE card_id = 1;

UPDATE Vehicle
SET status = 'In Maintenance'
WHERE vehicle_id = 9;

UPDATE Driver
SET license_type = 'Metro License'
WHERE driver_id = 16;

-- DELETE Queries (Three Different Table)
DELETE FROM Tap WHERE tap_id = 7;
DELETE FROM Maintenance WHERE maintenance_id = 48;
DELETE FROM Trip WHERE trip_id = 47;

-- WHERE + Comparison Operators
SELECT * FROM Vehicle WHERE capacity > 500;
SELECT * FROM Card WHERE balance < 20;
SELECT * FROM Driver WHERE hire_date < '2018-01-01';

-- WHERE + Arithmetic Operators 
SELECT card_id, balance + 10 AS new_balance
FROM Card;

SELECT vehicle_id, capacity * 2 AS double_capacity
FROM Vehicle;

SELECT maintenance_id, cost / 2 AS half_cost
FROM Maintenance;

--  WHERE + Logical Operators
SELECT * FROM Card
WHERE status = 'Active' AND balance > 50;

SELECT * FROM Vehicle
WHERE status = 'Active' OR status = 'In Maintenance';

SELECT * FROM Driver
WHERE NOT license_type = 'Bus License';

-- WHERE + Special Operators
-- BETWEEN
SELECT * FROM Maintenance
WHERE cost BETWEEN 5000 AND 10000;
-- LIKE
SELECT * FROM Stop
WHERE stop_name LIKE '%Kadıköy%';
-- IN
SELECT * FROM Route
WHERE route_id IN (3,5,8,11);

--  ORDER BY 
SELECT * FROM Card ORDER BY balance DESC;
SELECT * FROM Driver ORDER BY hire_date ASC;
SELECT * FROM Maintenance ORDER BY cost DESC;

--  DISTINCT
SELECT DISTINCT card_type FROM Card;
SELECT DISTINCT vehicle_type FROM Vehicle;
SELECT DISTINCT license_type FROM Driver;

-- STRING FUNCTIONS
SELECT UPPER(first_name) FROM Passenger;
SELECT LOWER(last_name) FROM Passenger;
SELECT LENGTH(route_name) FROM Route;
SELECT CONCAT(first_name,' ',last_name) FROM Driver;
SELECT SUBSTRING(stop_name,1,5) FROM Stop;
SELECT REPLACE(route_name,'M','Metro ') FROM Route;
SELECT TRIM(stop_name) FROM Stop;

-- NUMERIC FUNCTIONS
SELECT ROUND(balance) FROM Card;
SELECT CEILING(balance) FROM Card;
SELECT FLOOR(balance) FROM Card;
SELECT ABS(balance - 50) FROM Card;
SELECT MAX(cost) FROM Maintenance;
SELECT MIN(cost) FROM Maintenance;
SELECT AVG(cost) FROM Maintenance;

-- DATE FUNCTIONS
SELECT YEAR(hire_date) FROM Driver;
SELECT MONTH(hire_date) FROM Driver;
SELECT DAY(hire_date) FROM Driver;
SELECT DATEDIFF(arrival_time, departure_time) FROM Trip;
SELECT CURDATE();
SELECT NOW();
SELECT DATE(maintenance_date) FROM Maintenance;
SELECT ADDDATE(maintenance_date, INTERVAL 7 DAY) FROM Maintenance;
SELECT SUBDATE(maintenance_date, INTERVAL 1 MONTH) FROM Maintenance;
SELECT YEAR(departure_time) FROM Trip;

-- AGGREGATE FUNCTIONS
SELECT COUNT(*) FROM Passenger;
SELECT SUM(balance) FROM Card;
SELECT AVG(capacity) FROM Vehicle;

-- LIMIT
SELECT * FROM Card
ORDER BY balance DESC
LIMIT 5;

-- ROLLUP
SELECT vehicle_type, COUNT(*)
FROM Vehicle
GROUP BY vehicle_type WITH ROLLUP;

--  GROUP BY
SELECT card_type, COUNT(*) AS total_cards
FROM Card
GROUP BY card_type;

SELECT vehicle_type, COUNT(*) AS total_vehicles
FROM Vehicle
GROUP BY vehicle_type;

SELECT license_type, COUNT(*) AS total_drivers
FROM Driver
GROUP BY license_type;

SELECT route_id, COUNT(*) AS total_trips
FROM Trip
GROUP BY route_id;

SELECT maintenance_type_id, SUM(cost) AS total_cost
FROM Maintenance
GROUP BY maintenance_type_id;

-- HAVING 
SELECT card_type, COUNT(*) AS total
FROM Card
GROUP BY card_type
HAVING COUNT(*) > 5;

SELECT maintenance_type_id, AVG(cost) AS avg_cost
FROM Maintenance
GROUP BY maintenance_type_id
HAVING AVG(cost) > 10000;

SELECT route_id, COUNT(*) AS trip_count
FROM Trip
GROUP BY route_id
HAVING COUNT(*) > 3;

SELECT vehicle_type, AVG(capacity) AS avg_capacity
FROM Vehicle
GROUP BY vehicle_type
HAVING AVG(capacity) > 500;

SELECT license_type, COUNT(*) AS total
FROM Driver
WHERE hire_date < '2018-01-01'
GROUP BY license_type
HAVING COUNT(*) > 3;

--                     JOIN QUERIES
-- INNER JOIN 
SELECT t.trip_id, r.route_name, t.departure_time
FROM Trip t
INNER JOIN Route r ON t.route_id = r.route_id;

SELECT p.first_name, p.last_name, c.card_type, c.balance
FROM Passenger p
JOIN Card c ON p.passenger_id = c.passenger_id;

SELECT t.trip_id, v.vehicle_type, d.first_name, d.last_name
FROM Trip t
JOIN Vehicle v ON t.vehicle_id = v.vehicle_id
JOIN Driver d ON t.driver_id = d.driver_id;

-- LEFT JOIN
SELECT v.vehicle_id, v.vehicle_type, m.maintenance_date
FROM Vehicle v
LEFT JOIN Maintenance m ON v.vehicle_id = m.vehicle_id;

-- RIGHT JOIN
SELECT m.maintenance_id, v.vehicle_type
FROM Maintenance m
RIGHT JOIN Vehicle v ON m.vehicle_id = v.vehicle_id;

-- TABLE JOIN
SELECT t.trip_id, r.route_name, v.vehicle_type,
       d.first_name, tap.tap_type
FROM Trip t
JOIN Route r ON t.route_id = r.route_id
JOIN Vehicle v ON t.vehicle_id = v.vehicle_id
JOIN Driver d ON t.driver_id = d.driver_id
JOIN Tap tap ON t.trip_id = tap.trip_id;

--                     SUBQUERY
-- Subquery in the WHERE clause
SELECT * FROM Vehicle
WHERE vehicle_id IN (
    SELECT vehicle_id FROM Maintenance
);

-- WHERE + SUBQUERY
SELECT * FROM Card
WHERE balance < (
    SELECT AVG(balance) FROM Card
);

-- Subquery in the SELECT clause
SELECT trip_id,
       (SELECT COUNT(*) FROM Trip) AS total_trips
FROM Trip;

-- CORRELATED SUBQUERY
SELECT t1.trip_id, t1.route_id
FROM Trip t1
WHERE DATEDIFF(t1.arrival_time, t1.departure_time) >
(
    SELECT AVG(DATEDIFF(t2.arrival_time, t2.departure_time))
    FROM Trip t2
    WHERE t2.route_id = t1.route_id
);

-- EXISTS
SELECT * FROM Card c
WHERE EXISTS (
    SELECT 1 FROM Tap t
    WHERE t.card_id = c.card_id
);

-- NOT EXISTS
SELECT * FROM Vehicle v
WHERE NOT EXISTS (
    SELECT 1 FROM Maintenance m
    WHERE m.vehicle_id = v.vehicle_id
);

-- TABLE COPYING
CREATE TABLE Vehicle_Backup AS
SELECT * FROM Vehicle;

-- USING VARIABLES IN MySQL
SET @max_cost = (SELECT MAX(cost) FROM Maintenance);

SELECT * FROM Maintenance
WHERE cost = @max_cost;

-- VIEW
CREATE VIEW Active_Passenger_Cards AS
SELECT 
    p.passenger_id,
    p.first_name,
    p.last_name,
    c.card_type,
    c.balance
FROM Passenger p
JOIN Card c ON p.passenger_id = c.passenger_id
WHERE c.status = 'Active';

-- STORED PROCEDURE
DELIMITER //

CREATE PROCEDURE AddBalanceToCard (
    IN p_card_id INT,
    IN p_amount DECIMAL(10,2)
)
BEGIN
    UPDATE Card
    SET balance = balance + p_amount
    WHERE card_id = p_card_id;

    SELECT card_id, balance
    FROM Card
    WHERE card_id = p_card_id;
END//
DELIMITER ;
CALL AddBalanceToCard(1, 25);

-- TRIGGER1
DELIMITER //

CREATE TRIGGER prevent_negative_balance
BEFORE UPDATE ON Card
FOR EACH ROW
BEGIN
    IF NEW.balance < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Balance cannot be negative';
    END IF;
END//
DELIMITER ;

-- TRIGGER2
CREATE TABLE Maintenance_Log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    vehicle_id INT,
    log_date DATETIME
);
DELIMITER //

CREATE TRIGGER maintenance_log_trigger
AFTER INSERT ON Maintenance
FOR EACH ROW
BEGIN
    INSERT INTO Maintenance_Log (vehicle_id, log_date)
    VALUES (NEW.vehicle_id, NOW());
END//

DELIMITER ;

-- TRIGGER3
DELIMITER //

CREATE TRIGGER block_expired_card
BEFORE INSERT ON Tap
FOR EACH ROW
BEGIN
    IF (SELECT status FROM Card WHERE card_id = NEW.card_id) = 'Expired' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Expired cards cannot be used';
    END IF;
END//
DELIMITER ;















