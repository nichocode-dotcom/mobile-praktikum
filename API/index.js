const express= require('express');
const app = express();
const db = require("./database");

app.use(express.json());

app.use((req, res, next) => {
    res.header('Access-Control-Allow-Origin', '*');
    res.header('Access-Control-Allow-Methods', 'GET, POST, PUT, DELETE, OPTIONS');
    res.header('Access-Control-Allow-Headers', 'Content-Type, Authorization');
    if (req.method === 'OPTIONS') {
        return res.sendStatus(204);
    }
    next();
});

app.get('/api/pengguna', async (req, res) => {
    try {
        const [rows] = await db.query(
            'SELECT id_pengguna, nama_user, pass_user FROM pengguna ORDER BY id_pengguna ASC'
        );
        return res.status(200).json({
            status: true,
            messega: "Data pengguna berhasil diambil",
            jumlah: rows.length,
            data: rows
        });
    } catch (error) {
        console.error('Error Pengguna', error);
        return res.status(500).json({
            status: false,
            messega: "Terjadi kesalahan di server"
        })
    }
});

app.post('/api/login', async (req, res) => {
    try {
        const { nama_user, pass_user } = req.body;
        if (!nama_user || !pass_user) {
            return res.status(400).json({
                status: false,
                message: 'Username dan password harus diisi'
            });
        }
        const [rows] = await db.query(
            `SELECT id_pengguna, nama_user
             FROM pengguna
             WHERE nama_user = ? AND pass_user = ?`,
            [nama_user, pass_user]
        );
        if (rows.length === 0) {
            return res.status(401).json({
                status: false,
                message: 'Username atau password salah'
            });
        }
        return res.status(200).json({
            status: true,
            message: 'Login berhasil',
            data: rows[0]
        });
    } catch (error) {
        console.error('Error Login:', error);
        return res.status(500).json({
            status: false,
            message: 'Terjadi kesalahan pada server'
        });
    }
});

app.post('/api/simpanpengguna', async (req, res) => {
    try {
        const { nama_user, pass_user } = req.body;
        if (!nama_user || !pass_user) {
            return res.status(400).json({
                status: false,
                message: 'Nama user dan password harus diisi'
            });
        }

        const [rows] = await db.query(
            `SELECT id_pengguna
             FROM pengguna
             WHERE nama_user = ?`,
            [nama_user]
        );

        if (rows.length > 0) {
            return res.status(409).json({
                status: false,
                message: 'Username sudah digunakan'
            });
        }

        const [result] = await db.query(
            `INSERT INTO pengguna
             (nama_user, pass_user)
             VALUES (?, ?)`,
            [nama_user, pass_user]
        );

        return res.status(201).json({
            status: true,
            message: 'Data pengguna berhasil disimpan',
            data: {
                id_pengguna: result.insertId,
                nama_user
            }
        });
    } catch (error) {
        console.error('Error Simpan Pengguna:', error);
        return res.status(500).json({
            status: false,
            message: 'Terjadi kesalahan pada server'
        });
    }
});

app.listen(3000, () => {
    console.log('Server jalan di http://localhost:3000');
});

