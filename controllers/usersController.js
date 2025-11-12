const db = require("../config/db");
exports.getAllUsers = (req, res) => {
  db.query("SELECT id, nama, jabatan, username FROM users", (err, results) => {
    if (err) return res.status(500).json({ error: err });
    res.json(results);
  });
};
exports.createUser = (req, res) => {
  const { nama, jabatan, username, password } = req.body;
  db.query(
    "INSERT INTO users (nama, jabatan, username, password) VALUES (?, ?, ?, ?)",
    [nama, jabatan, username, password],
    (err, result) => {
      if (err) return res.status(500).json({ error: err });
      res.json({ id: result.insertId });
    }
  );
};
exports.updateUser = (req, res) => {
  const { id } = req.params;
  const { nama, jabatan, username, password } = req.body;
  const query = password
    ? "UPDATE users SET nama=?, jabatan=?, username=?, password=? WHERE id=?"
    : "UPDATE users SET nama=?, jabatan=?, username=? WHERE id=?";
  const values = password
    ? [nama, jabatan, username, password, id]
    : [nama, jabatan, username, id];
  db.query(query, values, (err) => {
    if (err) return res.status(500).json({ error: err });
    res.json({ message: "User updated" });
  });
};
exports.deleteUser = (req, res) => {
  const { id } = req.params;
  db.query("DELETE FROM users WHERE id=?", [id], (err) => {
    if (err) return res.status(500).json({ error: err });
    res.json({ message: "User deleted" });
  });
};