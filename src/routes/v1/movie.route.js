const express = require("express");
const router = express.Router();
const movieController = require("../../controllers/movie.controller");

router.use((req, res, next) => {
  console.log(`📩 Movie route hit: ${req.method} ${req.originalUrl}`);
  next();
});
router.post("/", movieController.create);
router.get("/", movieController.getAll);
router.get("/:id", movieController.getById);
router.put("/:id", movieController.update);
router.delete("/:id", movieController.remove);

module.exports = router;
