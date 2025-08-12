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
      return res.status(409).json({
        message: "Movie with this name already exists.",
      });
    }
    res
      .status(500)
      .json({ message: "Internal Server Error", error: error.message });
  }
};
const getAll = async (req, res) => {
  try {
    const movie = await movieService.getAll();
    res.json({ succes: true, data: movie });
  } catch (error) {
    res.status(500).json({ message: error.message });
  }
};
const getById = async (req, res) => {
  try {
    const movie = await movieService.getById(req.params.id);
    if (!movie) {
      return res.status(404).json({ message: "movie not found" });
    }
    res.json({ data: true, data: movie });
  } catch (error) {
    res.status(500).json({ message: error.message });
  }
};
const update = async (req, res) => {
  try {
    const update = await movieService.update(req.params.id, req.body);
    if (!update) {
      return res.status(404).json({ message: "movie not found" });
    }
    res.json({ succes: true, message: "movie updated successfully" });
  } catch (error) {
    res.status(500).json({ message: error.message });
  }
};

const remove = async (req, res) => {
  try {
    const deleted = await movieService.remove(req.params.id);
    if (!deleted) {
      return res.status(404).json({ message: "Movie not Found" });
    }
    res.json({ succes: true, message: "movie deleted succesfully" });
  } catch (error) {
    res.status(500).json({ message: error.message });
  }
};

module.exports = {
  create,
  getAll,
  getById,
  update,
  remove,
};
