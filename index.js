require("dotenv").config();
const express = require("express");
const db = require("./src/configs/db");
const app = express();
const port = process.env.PORT || "3000";
app.listen(port, async () => {
  try {
    const [rows] = await db.query("SELECT 1");
    console.log("✅ DB test query success:", rows);
  } catch (err) {
    console.error("❌ DB test query failed:", err.message);
  }
});
