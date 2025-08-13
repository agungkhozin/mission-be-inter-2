const db = require("../configs/db");

const create = async (movieData) => {
  const {
    movie_id,
    title,
    description,
    image,
    type,
    age_rating,
    duration,
    episodes,
  } = movieData;
  const [result] = await db.query(
    "INSERT INTO movies (movie_id, title, description, image, type, age_rating, duration, episodes) VALUES (?, ?, ?, ?, ?, ?, ?, ?)",
    [movie_id, title, description, image, type, age_rating, duration, episodes]
  );
  return result.insertId;
};

const getAll = async () => {
  const [rows] = await db.query("SELECT * FROM movies");
  return rows;
};

const getById = async (movie_id) => {
  const [rows] = await db.query("SELECT * FROM movies WHERE movie_id = ?", [
    movie_id,
  ]);
  return rows[0];
};

const update = async (movie_id, movieData) => {
  const fields = [];
  const values = [];

  for (const [key, value] of Object.entries(movieData)) {
    fields.push(`${key} = ?`);
    values.push(value);
  }

  values.push(movie_id);

  const [result] = await db.query(
    `UPDATE movies SET ${fields.join(", ")} WHERE movie_id = ?`,
    values
  );

  return result.affectedRows > 0;
};

const remove = async (movie_id) => {
  const [result] = await db.query("DELETE FROM movies WHERE movie_id = ?", [
    movie_id,
  ]);
  return result.affectedRows > 0;
};

module.exports = {
  create,
  getAll,
  getById,
  update,
  remove,
};
