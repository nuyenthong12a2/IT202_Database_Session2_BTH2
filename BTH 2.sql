
USE riki;

CREATE TABLE Persons (
    personId INT NOT NULL,
    lastName VARCHAR(255) NOT NULL,
    firstName VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE,
    address VARCHAR(255),
    city VARCHAR(255),
    PRIMARY KEY (personId)
);


CREATE TABLE hobbies (
    id INT NOT NULL,
    name VARCHAR(100),
    personId INT,
    PRIMARY KEY (id),
    -- Ràng buộc CHECK độ dài tên > 4 ký tự
    CONSTRAINT CHK_HobbyName CHECK (LENGTH(name) > 4),
    -- Khóa ngoại tham chiếu đến bảng Persons
    CONSTRAINT FK_PersonHobby FOREIGN KEY (personId) REFERENCES Persons(personId)
);





ALTER TABLE Persons 
ADD phone VARCHAR(20);


ALTER TABLE Persons 
DROP COLUMN city;