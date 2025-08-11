const movieModel = require("../models/movie.model");
const movieService = require("../services/movie.service");
const create = (movieData) => {
  return movieModel.create(movieData);
};
const movieService = { create };
module.exports = movieService;
