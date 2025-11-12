const express = require("express");
const router = express.Router();
const {
  getAllUlasan,
  createUlasan,
  updateUlasan,
  deleteUlasan,
  getUlasanSummary,
} = require("../controllers/ulasanController");

router.get("/summary", getUlasanSummary);
router.get("/", getAllUlasan);
router.post("/", createUlasan);
router.put("/:id", updateUlasan);
router.delete("/:id", deleteUlasan);

module.exports = router;