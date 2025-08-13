require("dotenv").config();
const express = require("express");
const db = require("./src/configs/db");
const app = express();
const port = process.env.PORT || "3000";

app.use(express.json());
app.use(express.urlencoded({ extended: true }));
app.use("/api/v1", require("./src/routes/v1"));

app.use("/health", (req, res) => {
  res.send({ message: "OK" });
});
app.listen(port, async () => {
  try {
    const [rows] = await db.query("SELECT 1");
    console.log("DB test query success:", rows);
    console.log(`Server running on http://localhost:${port}`);
  } catch (err) {
    console.error("DB test query failed:", err.message);
  }
});
