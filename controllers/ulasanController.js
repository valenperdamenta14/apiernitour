const db = require("../config/db");
exports.getAllUlasan = (req, res) => {
  db.query("SELECT * FROM db_ulasan", (err, results) => {
    if (err) return res.status(500).json({ error: err });
    res.json(results);
  });
};
exports.createUlasan = (req, res) => {
  const { nama, guide, food, transport, hotel, attractions, sentimen } = req.body;
  if (!nama || !guide || !food || !transport || !hotel || !attractions || !sentimen) {
    return res.status(400).json({ message: "Semua field harus diisi." });
  }
  db.query(
    "INSERT INTO db_ulasan (nama, guide, food, transport, hotel, attractions, sentimen) VALUES (?, ?, ?, ?, ?, ?, ?)",
    [nama, guide, food, transport, hotel, attractions, sentimen],
    (err, result) => {
      if (err) return res.status(500).json({ message: "Gagal menyimpan ulasan." });
      res.status(201).json({ message: "Ulasan berhasil disimpan." });
    }
  );
};
exports.updateUlasan = (req, res) => {
  const { id } = req.params;
  const { nama, guide, food, transport, hotel, attractions, sentimen } = req.body;
  if (!nama || !guide || !food || !transport || !hotel || !attractions || !sentimen) {
    return res.status(400).json({ message: "Semua field harus diisi." });
  }
  const query = `
    UPDATE db_ulasan SET
      nama = ?, guide = ?, food = ?, transport = ?, hotel = ?, attractions = ?, sentimen = ?
    WHERE id = ?
  `;
  db.query(query, [nama, guide, food, transport, hotel, attractions, sentimen, id], (err, result) => {
    if (err) return res.status(500).json({ message: "Gagal mengupdate ulasan." });
    res.json({ message: "Ulasan berhasil diperbarui." });
  });
};
exports.deleteUlasan = (req, res) => {
  const { id } = req.params;
  db.query("DELETE FROM db_ulasan WHERE id=?", [id], (err) => {
    if (err) return res.status(500).json({ error: err });
    res.json({ message: "Ulasan deleted" });
  });
};
exports.getUlasanSummary = (req, res) => {
  const totalQuery = "SELECT COUNT(*) AS total FROM db_ulasan WHERE sentimen IN ('Positif','Negatif')";
  const positifQuery = "SELECT COUNT(*) AS positif FROM db_ulasan WHERE LOWER(sentimen) = 'Positif'";
  db.query(totalQuery, (err, totalResult) => {
    if (err) return res.status(500).json({ error: err });
    db.query(positifQuery, (err2, positifResult) => {
      if (err2) return res.status(500).json({ error: err2 });
      res.json({
        total: totalResult[0].total,
        positif: positifResult[0].positif,
      });
    });
  });
};