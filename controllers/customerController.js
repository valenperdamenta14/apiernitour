const db = require("../config/db");
exports.getAllCustomers = (req, res) => {
  db.query("SELECT * FROM db_customer", (err, results) => {
    if (err) return res.status(500).json({ error: err });
    res.json(results);
  });
};
exports.createCustomer = (req, res) => {
  const { nama, email, telepon } = req.body;
  db.query(
    "INSERT INTO db_customer (nama, email, telepon) VALUES (?, ?, ?)",
    [nama, email, telepon],
    (err, result) => {
      if (err) return res.status(500).json({ error: err });
      res.json({ id: result.insertId });
    }
  );
};
exports.updateCustomer = (req, res) => {
  const { id } = req.params;
  const { nama, email, telepon } = req.body;
  db.query(
    "UPDATE db_customer SET nama=?, email=?, telepon=? WHERE id=?",
    [nama, email, telepon, id],
    (err) => {
      if (err) return res.status(500).json({ error: err });
      res.json({ message: "Customer updated" });
    }
  );
};
exports.deleteCustomer = (req, res) => {
  const { id } = req.params;
  db.query("DELETE FROM db_customer WHERE id=?", [id], (err) => {
    if (err) return res.status(500).json({ error: err });
    res.json({ message: "Customer deleted" });
  });
};
exports.getCustomerById = (req, res) => {
  const { id } = req.params;
  db.query("SELECT * FROM db_customer WHERE id = ?", [id], (err, results) => {
    if (err) return res.status(500).json({ message: "Gagal mengambil data." });
    if (results.length === 0)
      return res.status(404).json({ message: "Customer tidak ditemukan." });
    res.json(results[0]);
  });
};