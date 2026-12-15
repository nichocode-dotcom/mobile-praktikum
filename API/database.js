const mysql = require("mysql2");

const db = mysql.createPool({
  host: "localhost",
  user: "root",
  password: "",
  database: "db_pam_api",
  waitForConnections: true,
  connectionLimit: 10
});

db.getConnection((err, connection) => {
  if (err) {
    console.log("Database gagal terhubung:", err.message);
  } else {
    console.log("Database berhasil terhubung!");
    connection.release();
  }
});

module.exports = db.promise();