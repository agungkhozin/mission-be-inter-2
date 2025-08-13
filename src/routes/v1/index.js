const express = require("express");
const router = express.Router();
const movieRoutes = require("./movie.route");
router.use((req, res, next) => {
  console.log(`📌 v1 route hit: ${req.method} ${req.originalUrl}`);
  next();
});

router.use("/movie", movieRoutes);

module.exports = router;
