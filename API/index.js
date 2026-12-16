const express= require('express');
const app = express();
const db = require("./database");

app.use((req, res, next) => {
    res.setHeader('Access-Control-Allow-Origin', '*');
    res.setHeader('Access-Control-Allow-Methods', 'GET, POST, PUT, DELETE, OPTIONS');
    res.setHeader('Access-Control-Allow-Headers', 'Content-Type, Authorization');
    if (req.method === 'OPTIONS') {
        return res.status(204).end();
    }
    next();
});

app.use(express.json());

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

app.get('/api/mahasiswa', async (req, res) => {
    try {
        const [rows] = await db.query(
            `SELECT id_mahasiswa, nim, nama_mahasiswa, prodi, angkatan, email
             FROM mahasiswa ORDER BY nama_mahasiswa ASC`
        );
        return res.status(200).json({ status: true, jumlah: rows.length, data: rows });
    } catch (error) {
        console.error('Error mengambil data mahasiswa:', error);
        return res.status(500).json({ status: false, message: 'Gagal mengambil data mahasiswa' });
    }
});

app.post('/api/simpanmahasiswa', async (req, res) => {
    try {
        const { nim, nama_mahasiswa, prodi, angkatan, email } = req.body;
        if (!nim || !nama_mahasiswa || !prodi || !angkatan || !email) {
            return res.status(400).json({
                status: false,
                message: 'NIM, nama mahasiswa, prodi, angkatan, dan email harus diisi'
            });
        }

        if (!/^\S+@\S+\.\S+$/.test(email)) {
            return res.status(400).json({ status: false, message: 'Format email tidak valid' });
        }
        if (!Number.isInteger(Number(angkatan)) || Number(angkatan) < 1900 || Number(angkatan) > 2100) {
            return res.status(400).json({ status: false, message: 'Angkatan harus berupa tahun yang valid' });
        }

        const [rows] = await db.query(
            'SELECT nim FROM mahasiswa WHERE nim = ? OR email = ?',
            [nim.trim(), email.trim()]
        );

        if (rows.length > 0) {
            return res.status(409).json({
                status: false,
                message: 'NIM atau email sudah terdaftar'
            });
        }

        const [result] = await db.query(
            `INSERT INTO mahasiswa (nim, nama_mahasiswa, prodi, angkatan, email)
             VALUES (?, ?, ?, ?, ?)`,
            [nim.trim(), nama_mahasiswa.trim(), prodi.trim(), Number(angkatan), email.trim()]
        );

        return res.status(201).json({
            status: true,
            message: 'Data mahasiswa berhasil disimpan',
            data: {
                id_mahasiswa: result.insertId,
                nim: nim.trim(),
                nama_mahasiswa: nama_mahasiswa.trim(),
                prodi: prodi.trim(),
                angkatan: Number(angkatan),
                email: email.trim()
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

