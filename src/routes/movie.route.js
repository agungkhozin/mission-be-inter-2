const express = require("express");
const movieController = require("../controllers/movie.controller");
const router = express.router();
router.post("/", movieController.create);
module.exports = router;
