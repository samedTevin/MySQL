-- INSTAGRAM DATABASE CLONE
CREATE DATABASE ig_clone;
USE ig_clone;

-- Users Schema
CREATE TABLE users(
id INT PRIMARY KEY AUTO_INCREMENT,
username VARCHAR(250) UNIQUE NOT NULL,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Photos Schema
CREATE TABLE photos(
id INT PRIMARY KEY AUTO_INCREMENT,
image_url VARCHAR(250) NOT NULL,
user_id INT NOT NULL,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY(user_id) REFERENCES users(id)
);

-- Comments Schema
CREATE TABLE comments(
	id INT PRIMARY KEY AUTO_INCREMENT,
    comment_text VARCHAR(250) NOT NULL,
    user_id INT NOT NULL,
    photo_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY(user_id) REFERENCES users(id),
    FOREIGN KEY(photo_id) REFERENCES photos(id)
);

-- Likes Schema
CREATE TABLE likes(
	user_id INT NOT NULL,
    photo_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY(user_id) REFERENCES users(id),
    FOREIGN KEY(photo_id) REFERENCES photos(id),
    PRIMARY KEY(user_id, photo_id) -- not allow to insert likes that are exactly same.
);

-- Followers Schema
CREATE TABLE follows(
	follower_id INT NOT NULL,
    followee_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT NOW(),
    FOREIGN KEY(follower_id) REFERENCES users(id),
    FOREIGN KEY(followee_id) REFERENCES users(id),
	-- PRIMARY KEY(follower_id, followee_id) prevents a user from following the same person twice.
	-- Ensures each follower→followee pair is unique (relationship table needs a composite key).
	-- Order of columns doesn't affect uniqueness, only the index order for performance.
    PRIMARY KEY(follower_id, followee_id)
);

-- Hashtag Schema
CREATE TABLE tags(
	id INT AUTO_INCREMENT PRIMARY KEY,
    tag_name VARCHAR(250) UNIQUE,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE photo_tags(
	photo_id INT NOT NULL,
	tag_id INT NOT NULL,
    FOREIGN KEY(photo_id) REFERENCES photos(id),
    FOREIGN KEY(tag_id) REFERENCES tags(id),
    PRIMARY KEY(photo_id, tag_id)
);



