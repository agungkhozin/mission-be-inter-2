require("dotenv").config();
const express = require("express");
const db = require("./src/configs/db");
const app = express();
const port = process.env.port || "3000";
app.listen(port, () => {
  db.query("SELECT 1");
  console.log("Server is starting at $ (port)");
});
