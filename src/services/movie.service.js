const movieModel = require("../models/movie.model");
const create = (movieData) => {
  return movieModel.create(movieData);
};
const movieService = {
  create,
};
module.exports = movieService; 
