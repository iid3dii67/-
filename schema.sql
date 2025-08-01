CREATE TABLE User (
                      id BIGINT AUTO_INCREMENT PRIMARY KEY,
                      email VARCHAR(255) NOT NULL UNIQUE,
                      password VARCHAR(255) NOT NULL,
                      name VARCHAR(100) NOT NULL,
                      createdAt DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Calendar (
                          id BIGINT AUTO_INCREMENT PRIMARY KEY,
                          user_id BIGINT NOT NULL,
                          name VARCHAR(255) NOT NULL,
                          description TEXT,
                          createdAt DATETIME DEFAULT CURRENT_TIMESTAMP,
                          FOREIGN KEY (user_id) REFERENCES User(id)
);

CREATE TABLE Event (
                       id BIGINT AUTO_INCREMENT PRIMARY KEY,
                       calendar_id BIGINT NOT NULL,
                       title VARCHAR(255) NOT NULL,
                       content TEXT,
                       startDateTime DATETIME NOT NULL,
                       endDateTime DATETIME NOT NULL,
                       location VARCHAR(255),
                       FOREIGN KEY (calendar_id) REFERENCES Calendar(id)
);
