const movieModel = require("../models/movie.model");
const create = async (movieData) => {
  return await movieModel.create(movieData);
};
const getAll = async () => {
  return await movieModel.getAll();
};
const getById = async (id) => {
  return await movieModel.getById(id);
};
const update = async (id, movieData) => {
  return await movieModel.update(id, movieData);
};
const remove = async (id) => {
  return await movieModel.remove(id);
};

module.exports = {
  create,
  getAll,
  getById,
  update,
  remove,
};
