-- ============================================================
-- BABY CARE SYSTEM | MD Dulare (2501716141) | MCSP-232
-- Synopsis Section 7.4 ke exact 7 tables
-- ============================================================
DROP DATABASE IF EXISTS babycare;
CREATE DATABASE babycare DEFAULT CHARACTER SET utf8mb4;
USE babycare;

-- 1. User_Detail
CREATE TABLE User_Detail (
    user_id    VARCHAR(20)  NOT NULL,
    first_name VARCHAR(50)  NOT NULL,
    last_name  VARCHAR(50)  NOT NULL,
    email      VARCHAR(100) NOT NULL,
    password   VARCHAR(255) NOT NULL,
    gender     VARCHAR(10)  NOT NULL,
    mobile     VARCHAR(15)  NOT NULL,
    dob        DATE         NOT NULL,
    usertype   VARCHAR(20)  NOT NULL DEFAULT 'Parent',
    PRIMARY KEY (user_id),
    UNIQUE KEY uq_user_email (email)
) ENGINE=InnoDB;

-- 2. Childinfo
CREATE TABLE Childinfo (
    child_id    VARCHAR(20)  NOT NULL,
    user_id     VARCHAR(20)  NOT NULL,
    first_name  VARCHAR(50)  NOT NULL,
    father_name VARCHAR(50)  NOT NULL,
    mother_name VARCHAR(50)  NOT NULL,
    birth_place VARCHAR(50)  NOT NULL,
    gender      VARCHAR(10)  NOT NULL,
    address     VARCHAR(255) NOT NULL,
    p_number    VARCHAR(15)  NOT NULL,
    dob         DATE         NOT NULL,
    country     VARCHAR(50)  NOT NULL,
    photo       VARCHAR(255) NOT NULL DEFAULT '',
    PRIMARY KEY (child_id),
    KEY idx_child_user (user_id),
    CONSTRAINT fk_child_user FOREIGN KEY (user_id)
        REFERENCES User_Detail(user_id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- 3. Illness_rec
CREATE TABLE Illness_rec (
    appointment_id  VARCHAR(20)  NOT NULL,
    child_id        VARCHAR(20)  NOT NULL,
    illness_name    VARCHAR(100) NOT NULL,
    doctor_name     VARCHAR(100) NOT NULL,
    hospital_name   VARCHAR(100) NOT NULL,
    illness_date    DATE         NOT NULL,
    treatment_date  DATE         NOT NULL,
    treatment_place VARCHAR(100) NOT NULL,
    PRIMARY KEY (appointment_id),
    KEY idx_ill_child (child_id),
    CONSTRAINT fk_ill_child FOREIGN KEY (child_id)
        REFERENCES Childinfo(child_id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- 4. Friend
CREATE TABLE Friend (
    friend_id   VARCHAR(20)  NOT NULL,
    child_id    VARCHAR(20)  NOT NULL,
    friend_name VARCHAR(50)  NOT NULL,
    address     VARCHAR(255) NOT NULL,
    gender      VARCHAR(10)  NOT NULL,
    phone_no    VARCHAR(15)  NOT NULL,
    PRIMARY KEY (friend_id),
    KEY idx_frnd_child (child_id),
    CONSTRAINT fk_frnd_child FOREIGN KEY (child_id)
        REFERENCES Childinfo(child_id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- 5. Event
CREATE TABLE Event (
    event_id        VARCHAR(20)  NOT NULL,
    child_id        VARCHAR(20)  NOT NULL,
    event_name      VARCHAR(100) NOT NULL,
    event_type      VARCHAR(50)  NOT NULL,
    event_place     VARCHAR(100) NOT NULL,
    no_of_guest     INT          NOT NULL,
    event_organizer VARCHAR(100) NOT NULL,
    PRIMARY KEY (event_id),
    KEY idx_evt_child (child_id),
    CONSTRAINT fk_evt_child FOREIGN KEY (child_id)
        REFERENCES Childinfo(child_id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- 6. Food_Prod
CREATE TABLE Food_Prod (
    product_id VARCHAR(20)  NOT NULL,
    name       VARCHAR(100) NOT NULL,
    type       VARCHAR(50)  NOT NULL,
    brand      VARCHAR(50)  NOT NULL,
    quantity   INT          NOT NULL DEFAULT 0,
    details    VARCHAR(255) NOT NULL,
    PRIMARY KEY (product_id)
) ENGINE=InnoDB;

-- 7. Query
CREATE TABLE Query (
    query_id   VARCHAR(20)  NOT NULL,
    user_id    VARCHAR(20)  NOT NULL,
    email      VARCHAR(100) NOT NULL,
    contact    VARCHAR(15)  NOT NULL,
    subject    VARCHAR(100) NOT NULL,
    message    TEXT         NOT NULL,
    q_date     DATE         NOT NULL,
    response   TEXT         NULL,
    attachment VARCHAR(255) NULL,
    PRIMARY KEY (query_id),
    KEY idx_query_user (user_id),
    CONSTRAINT fk_query_user FOREIGN KEY (user_id)
        REFERENCES User_Detail(user_id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Sample products (Module 10)
INSERT INTO Food_Prod VALUES
('PR001','Cerelac Wheat','Diet','Nestle',50,'Infant cereal, 6+ months, 300g pack'),
('PR002','Baby Vita','Diet','Abbott',30,'Nutritional supplement for toddlers'),
('PR003','Baby Lotion','Hygiene','Johnson',40,'Gentle moisturising lotion 200ml');

SHOW TABLES;