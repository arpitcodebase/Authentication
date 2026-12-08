const express = require("express");
const router = express.Router();
const db = require("../db");


// ================= CUSTOMER REGISTER =================
router.post("/customerregister", (req, res) => {
  const { username, password, name, mobile } = req.body;

  if (!username || !password || !name || !mobile) {
    return res.status(400).json({ message: "All fields required" });
  }

  db.query(
    "INSERT INTO users (username, password, role) VALUES (?, ?, 'customer')",
    [username, password],
    (err, userResult) => {
      if (err) return res.status(500).json({ message: err.sqlMessage });

      const userId = userResult.insertId;

      db.query(
        "INSERT INTO customer (user_id, customer_name, mobile) VALUES (?, ?, ?)",
        [userId, name, mobile],
        (err) => {
          if (err) return res.status(500).json({ message: err.sqlMessage });
          res.json({ message: "Customer registered successfully" });
        }
      );
    }
  );
});


// ================= EMPLOYEE REGISTER =================
router.post("/employeeregister", (req, res) => {
  const { username, password, name, profession, mobile } = req.body;

  if (!username || !password || !name || !profession || !mobile) {
    return res.status(400).json({ message: "All fields required" });
  }

  db.query(
    "INSERT INTO users (username, password, role) VALUES (?, ?, 'employee')",
    [username, password],
    (err, userResult) => {
      if (err) return res.status(500).json({ message: err.sqlMessage });

      const userId = userResult.insertId;

      db.query(
        "SELECT profession_id FROM profession WHERE profession_name=?",
        [profession],
        (err, profResult) => {
          if (err) return res.status(500).json({ message: err.sqlMessage });

          const insertEmployee = (professionId) => {
            db.query(
              "INSERT INTO employee (user_id, employee_name, mobile, profession_id) VALUES (?, ?, ?, ?)",
              [userId, name, mobile, professionId],
              (err) => {
                if (err) return res.status(500).json({ message: err.sqlMessage });
                res.json({ message: "Employee registered successfully" });
              }
            );
          };

          if (profResult.length > 0) {
            insertEmployee(profResult[0].profession_id);
          } else {
            db.query(
              "INSERT INTO profession (profession_name) VALUES (?)",
              [profession],
              (err, newProf) => {
                if (err) return res.status(500).json({ message: err.sqlMessage });
                insertEmployee(newProf.insertId);
              }
            );
          }
        }
      );
    }
  );
});


// ================= LOGIN =================
router.post("/login", (req, res) => {
  const username = req.body.username?.trim();
  const password = req.body.password?.trim();

  db.query(
    "SELECT * FROM users WHERE username=?",
    [username],
    (err, result) => {
      if (err) return res.status(500).json({ message: err.sqlMessage });

      if (result.length === 0)
        return res.status(401).json({ message: "User not found" });

      if (result[0].password !== password)
        return res.status(401).json({ message: "Wrong password" });

      res.json({
        message: "Login successful",
        username:result[0].username,//to get the username on dashboard
        role: result[0].role
      });
    }
  );
});

module.exports = router;
