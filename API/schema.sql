CREATE DATABASE IF NOT EXISTS db_pam_api;
USE db_pam_api;

CREATE TABLE IF NOT EXISTS mahasiswa (
    id_mahasiswa INT UNSIGNED NOT NULL AUTO_INCREMENT,
    nim VARCHAR(30) NOT NULL,
    nama_mahasiswa VARCHAR(150) NOT NULL,
    prodi VARCHAR(120) NOT NULL,
    angkatan YEAR NOT NULL,
    email VARCHAR(254) NOT NULL,
    PRIMARY KEY (id_mahasiswa),
    UNIQUE KEY uq_mahasiswa_nim (nim),
    UNIQUE KEY uq_mahasiswa_email (email)
);
