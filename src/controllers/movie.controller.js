const movieModel = require("../models/movie.model");
const movieService = require("../services/movie.service");
const create = async (req, res) => {
  try {
    const {
      movie_id,
      title,
      description,
      image,
      type,
      age_rating,
      duration,
      episodes,
    } = req.body;
    if (
      !movie_id ||
      !title ||
      !description ||
      !image ||
      !type ||
      !age_rating ||
      !duration ||
      !episodes
    ) {
      return res.status(400).json({
        succes: false,
        message:
          "movie_id, title, description, image, type, age_rating, duration, and episodes are requaired",
      });
    }
    const movieData = req.body;
    const movieId = await movieService.create(movieData);
    movieData.movieId = movieId;
    return res.status(201).json({ succes: true, data: movieData });
  } catch (error) {
    console.error("Error creating movie:", error);
    if (error.code === "ER_DUP_ENTRY") {
      return res
        .status(409)
        .json({ message: "Movie with this name already exists." });
    }
    res
      .status(500)
      .json({ message: "Internal Server Error", error: error.message });
  }
};
const movieController = {
  create,
};
module.exports = movieController;
