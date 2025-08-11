const db = require("../configs/db");
const create = async (moviesData) => {
  //  `id` int(11) NOT NULL AUTO_INCREMENT,
  //`title` varchar(255) DEFAULT NULL,
  //`description` text DEFAULT NULL,
  //`image` varchar(255) DEFAULT NULL,
  //`type` varchar(50) DEFAULT NULL,
  //`age_rating` varchar(10) DEFAULT NULL,
  //`duration` varchar(20) DEFAULT NULL,
  //`episodes` int(11) DEFAULT NULL,
  //PRIMARY KEY (`id`)
  const {
    movie_id,
    title,
    description,
    image,
    type,
    age_rating,
    duration,
    episodes,
  } = moviesData;
  const [result] = await db.execute(
    " insert into movie (movie_id, title, description, image, type, age_rating, duration, episodes) values (?, ?, ?, ?, ?, ?, ?, ?)",
    [movie_id, title, description, image, type, age_rating, duration, episodes]
  );
  return result.insertId;
};
const movieModel = {
  create,
};

module.exports = movieModel;
