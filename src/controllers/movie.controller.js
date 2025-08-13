const movieService = require("../services/movie.service");

const create = async (req, res) => {
  try {
    const { title, description, image, type, age_rating, duration, episodes } =
      req.body;

    if (!title || !description || !image || !type) {
      return res.status(400).json({
        success: false,
        message: "title, description, image, and type are required",
      });
    }

    const movieData = {
      title,
      description,
      image,
      type,
      age_rating: age_rating || null,
      duration: duration || null,
      episodes: episodes || null,
    };

    const movieId = await movieService.create(movieData);
    return res.status(201).json({
      success: true,
      movie_id: movieId,
      data: movieData,
    });
  } catch (error) {
    console.error("Error creating movie:", error);
    if (error.code === "ER_DUP_ENTRY") {
      return res.status(409).json({
        success: false,
        message: "Movie with this name already exists.",
      });
    }
    res.status(500).json({
      success: false,
      message: "Internal Server Error",
      error: error.message,
    });
  }
};

const getAll = async (req, res) => {
  try {
    const movies = await movieService.getAll();
    res.json({ success: true, data: movies });
  } catch (error) {
    res.status(500).json({ success: false, message: error.message });
  }
};

const getById = async (req, res) => {
  try {
    const movie = await movieService.getById(req.params.id);
    if (!movie) {
      return res
        .status(404)
        .json({ success: false, message: "Movie not found" });
    }
    res.json({ success: true, data: movie });
  } catch (error) {
    res.status(500).json({ success: false, message: error.message });
  }
};

const update = async (req, res) => {
  try {
    const updated = await movieService.update(req.params.id, req.body);
    if (!updated) {
      return res
        .status(404)
        .json({ success: false, message: "Movie not found" });
    }
    res.json({ success: true, message: "Movie updated successfully" });
  } catch (error) {
    res.status(500).json({ success: false, message: error.message });
  }
};

const remove = async (req, res) => {
  try {
    const deleted = await movieService.remove(req.params.id);
    if (!deleted) {
      return res
        .status(404)
        .json({ success: false, message: "Movie not found" });
    }
    res.json({ success: true, message: "Movie deleted successfully" });
  } catch (error) {
    res.status(500).json({ success: false, message: error.message });
  }
};

module.exports = {
  create,
  getAll,
  getById,
  update,
  remove,
};
