-- ============================================================
--  CORTIS OFFICIAL BAND WEBSITE — DATABASE DDL SCRIPT
--  Database : cortis_db
--  Engine   : MySQL 8.x / MariaDB 10.x (InnoDB)
--  Charset  : utf8mb4 — Collation: utf8mb4_unicode_ci
--  Author   : Auto-generated
--  Date     : 2026-11-09
-- ============================================================

-- -------------------------------------------------------------
-- 0. INISIALISASI DATABASE
-- -------------------------------------------------------------
DROP DATABASE IF EXISTS cortis_db;

CREATE DATABASE cortis_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE cortis_db;

-- ============================================================
-- 1. TABEL STANDALONE (Tidak memiliki dependensi FK)
-- ============================================================

-- -------------------------------------------------------------
-- A. members — Profil Personil Band
-- -------------------------------------------------------------
CREATE TABLE members (
    id          INT             AUTO_INCREMENT  PRIMARY KEY,
    stage_name  VARCHAR(50)     NOT NULL,
    role        VARCHAR(100)    NOT NULL,
    bio         TEXT            NOT NULL,
    photo_path  VARCHAR(255)    NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------------------------
-- D. videos — Katalog Video
-- -------------------------------------------------------------
CREATE TABLE videos (
    id              INT                             AUTO_INCREMENT  PRIMARY KEY,
    title           VARCHAR(150)                    NOT NULL,
    source_type     ENUM('youtube', 'local')        NOT NULL,
    video_url       VARCHAR(255)                    NOT NULL,
    thumbnail_path  VARCHAR(255)                    NOT NULL,
    release_date    DATE                            NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------------------------
-- G. gallery_photos — Dokumentasi Galeri
-- -------------------------------------------------------------
CREATE TABLE gallery_photos (
    id          INT             AUTO_INCREMENT  PRIMARY KEY,
    image_path  VARCHAR(255)    NOT NULL,
    caption     VARCHAR(100)    NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------------------------
-- H. notices — Pengumuman Resmi
-- -------------------------------------------------------------
CREATE TABLE notices (
    id              INT                             AUTO_INCREMENT  PRIMARY KEY,
    notice_number   INT                             NOT NULL,
    category        ENUM('birthday', 'info')        NOT NULL,
    title           VARCHAR(200)                    NOT NULL,
    notice_date     DATE                            NOT NULL,
    content         LONGTEXT                        NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- ============================================================
-- 2. TABEL PARENT (Induk yang direferensi oleh tabel anak)
-- ============================================================

-- -------------------------------------------------------------
-- B. albums — Induk Album
-- -------------------------------------------------------------
CREATE TABLE albums (
    id           VARCHAR(20)     PRIMARY KEY,
    title        VARCHAR(100)    NOT NULL,
    release_date DATE            NOT NULL,
    cover_path   VARCHAR(255)    NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------------------------
-- E. concert_schedules — Jadwal Konser
-- -------------------------------------------------------------
CREATE TABLE concert_schedules (
    id              INT                                     AUTO_INCREMENT  PRIMARY KEY,
    tour_title      VARCHAR(150)                            NOT NULL,
    concert_date    DATE                                    NOT NULL,
    location        VARCHAR(100)                            NOT NULL,
    venue           VARCHAR(150)                            NOT NULL,
    ticket_status   ENUM('AVAILABLE', 'SOLD OUT')           DEFAULT 'AVAILABLE'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- ============================================================
-- 3. TABEL CHILD (Anak dengan Foreign Key)
-- ============================================================

-- -------------------------------------------------------------
-- C. tracks — Lagu Album (FK → albums.id)
-- -------------------------------------------------------------
CREATE TABLE tracks (
    id              INT                             AUTO_INCREMENT  PRIMARY KEY,
    album_id        VARCHAR(20)                     NOT NULL,
    track_number    INT                             NOT NULL,
    title           VARCHAR(100)                    NOT NULL,
    duration        VARCHAR(10)                     NOT NULL,
    badge           ENUM('Full', 'Preview')         DEFAULT 'Full',
    audio_source    VARCHAR(500)                    NOT NULL,

    -- Foreign Key Constraint
    CONSTRAINT fk_tracks_album
        FOREIGN KEY (album_id)
        REFERENCES albums (id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -------------------------------------------------------------
-- F. ticket_orders — Transaksi Tiket (FK → concert_schedules.id)
-- -------------------------------------------------------------
CREATE TABLE ticket_orders (
    id                  INT                                         AUTO_INCREMENT  PRIMARY KEY,
    concert_id          INT                                         NOT NULL,
    fullname            VARCHAR(100)                                NOT NULL,
    identity_no         VARCHAR(16)                                 NOT NULL,
    email               VARCHAR(100)                                NOT NULL,
    phone               VARCHAR(20)                                 NOT NULL,
    ticket_category     VARCHAR(50)                                 NOT NULL,
    quantity            INT                                         DEFAULT 1,
    payment_method      VARCHAR(50)                                 NOT NULL,
    order_status        ENUM('PENDING', 'SUCCESS', 'FAILED')        DEFAULT 'PENDING',
    created_at          TIMESTAMP                                   DEFAULT CURRENT_TIMESTAMP,

    -- Foreign Key Constraint
    CONSTRAINT fk_ticket_orders_concert
        FOREIGN KEY (concert_id)
        REFERENCES concert_schedules (id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- ============================================================
-- 4. SAMPEL DATA (DUMMY) — untuk validasi relasi & JOIN
-- ============================================================

-- -------------------------------------------------------------
-- 4A. INSERT members
-- -------------------------------------------------------------
INSERT INTO members (stage_name, role, bio, photo_path) VALUES
('Arya',    'Vocalist',             'Vokalis utama CORTIS sejak awal berdirinya band. Dikenal dengan range vokal yang luas dan penuh emosi.',                     'assets/img/members/arya.jpg'),
('Bima',    'Lead Guitarist',       'Gitaris utama yang membawa warna khas riff dan solo melodis ke dalam setiap komposisi CORTIS.',                               'assets/img/members/bima.jpg'),
('Candra',  'Bassist',              'Penjaga fondasi low-end CORTIS. Groove-nya menjadi tulang punggung setiap lagu.',                                             'assets/img/members/candra.jpg'),
('Dimas',   'Drummer',              'Penggebuk drum bertenaga yang memadukan power dan presisi di setiap penampilan panggung.',                                    'assets/img/members/dimas.jpg'),
('Eka',     'Rhythm Guitarist',     'Gitaris ritme yang mengisi harmoni dan menambah kedalaman tekstur musik CORTIS.',                                             'assets/img/members/eka.jpg');

-- -------------------------------------------------------------
-- 4B. INSERT albums (PARENT)
-- -------------------------------------------------------------
INSERT INTO albums (id, title, release_date, cover_path) VALUES
('ALB-001',  'Gema Pertama',        '2024-03-15',   'assets/img/albums/gema-pertama.jpg'),
('ALB-002',  'Resonansi Malam',     '2025-07-20',   'assets/img/albums/resonansi-malam.jpg'),
('ALB-003',  'Cahaya Terakhir',     '2026-01-10',   'assets/img/albums/cahaya-terakhir.jpg');

-- -------------------------------------------------------------
-- 4C. INSERT tracks (CHILD → albums)
-- -------------------------------------------------------------
INSERT INTO tracks (album_id, track_number, title, duration, badge, audio_source) VALUES
-- Album: Gema Pertama (ALB-001)
('ALB-001', 1,  'Langkah Awal',         '4:12',     'Full',     'assets/audio/alb001/01-langkah-awal.mp3'),
('ALB-001', 2,  'Dentuman Hati',        '3:48',     'Full',     'assets/audio/alb001/02-dentuman-hati.mp3'),
('ALB-001', 3,  'Badai Sunyi',          '5:05',     'Preview',  'assets/audio/alb001/03-badai-sunyi-preview.mp3'),
('ALB-001', 4,  'Rindu yang Tersisa',   '4:30',     'Full',     'assets/audio/alb001/04-rindu-yang-tersisa.mp3'),
-- Album: Resonansi Malam (ALB-002)
('ALB-002', 1,  'Senja di Kota Tua',    '3:55',     'Full',     'assets/audio/alb002/01-senja-di-kota-tua.mp3'),
('ALB-002', 2,  'Bayangan Neon',        '4:20',     'Full',     'assets/audio/alb002/02-bayangan-neon.mp3'),
('ALB-002', 3,  'Luka Tersembunyi',     '5:15',     'Preview',  'assets/audio/alb002/03-luka-tersembunyi-preview.mp3'),
-- Album: Cahaya Terakhir (ALB-003)
('ALB-003', 1,  'Fajar Baru',           '4:00',     'Full',     'assets/audio/alb003/01-fajar-baru.mp3'),
('ALB-003', 2,  'Jejak Abu',            '3:40',     'Full',     'assets/audio/alb003/02-jejak-abu.mp3'),
('ALB-003', 3,  'Epilog',               '6:10',     'Full',     'assets/audio/alb003/03-epilog.mp3');

-- -------------------------------------------------------------
-- 4D. INSERT videos
-- -------------------------------------------------------------
INSERT INTO videos (title, source_type, video_url, thumbnail_path, release_date) VALUES
('Langkah Awal — Official Music Video',    'youtube',  'https://www.youtube.com/watch?v=EXAMPLE001',   'assets/img/videos/thumb-langkah-awal.jpg',     '2024-04-01'),
('Senja di Kota Tua — Lyric Video',        'youtube',  'https://www.youtube.com/watch?v=EXAMPLE002',   'assets/img/videos/thumb-senja.jpg',            '2025-08-05'),
('CORTIS — Live Session at Studio X',      'local',    'assets/video/live-session-studio-x.mp4',       'assets/img/videos/thumb-live-session.jpg',      '2026-02-14'),
('Behind The Scenes: Cahaya Terakhir',     'youtube',  'https://www.youtube.com/watch?v=EXAMPLE003',   'assets/img/videos/thumb-bts-cahaya.jpg',        '2026-03-01');

-- -------------------------------------------------------------
-- 4E. INSERT concert_schedules (PARENT)
-- -------------------------------------------------------------
INSERT INTO concert_schedules (tour_title, concert_date, location, venue, ticket_status) VALUES
('Tur Gema Nusantara 2026',    '2026-12-05',   'Jakarta',      'Istora Senayan',               'AVAILABLE'),
('Tur Gema Nusantara 2026',    '2026-12-12',   'Bandung',      'Sabuga ITB',                   'AVAILABLE'),
('Tur Gema Nusantara 2026',    '2026-12-19',   'Surabaya',     'Grand City Convex',            'SOLD OUT'),
('Resonansi Year-End Show',    '2026-12-31',   'Yogyakarta',   'Jogja Expo Center (JEC)',      'AVAILABLE');

-- -------------------------------------------------------------
-- 4F. INSERT ticket_orders (CHILD → concert_schedules)
-- -------------------------------------------------------------
INSERT INTO ticket_orders (concert_id, fullname, identity_no, email, phone, ticket_category, quantity, payment_method, order_status) VALUES
(1,     'Rina Marlina',        '3201234567890001',     'rina.marlina@email.com',       '081234567890',     'VIP',          2,  'Bank Transfer',    'SUCCESS'),
(1,     'Fajar Nugroho',       '3201234567890002',     'fajar.nugroho@email.com',      '085298765432',     'Regular',      4,  'E-Wallet (GoPay)', 'SUCCESS'),
(2,     'Sinta Dewi',          '3201234567890003',     'sinta.dewi@email.com',         '087812345678',     'VIP',          1,  'Credit Card',      'PENDING'),
(3,     'Budi Santoso',        '3201234567890004',     'budi.santoso@email.com',       '081398765000',     'Regular',      3,  'Bank Transfer',    'SUCCESS'),
(4,     'Mega Putri',          '3201234567890005',     'mega.putri@email.com',         '089912340000',     'VIP',          2,  'E-Wallet (OVO)',   'PENDING');

-- -------------------------------------------------------------
-- 4G. INSERT gallery_photos
-- -------------------------------------------------------------
INSERT INTO gallery_photos (image_path, caption) VALUES
('assets/img/gallery/concert-jakarta-2024.jpg',    'Konser perdana CORTIS di Jakarta, 2024'),
('assets/img/gallery/backstage-bandung.jpg',        'Momen backstage sebelum show di Bandung'),
('assets/img/gallery/studio-recording.jpg',         'Proses rekaman album Resonansi Malam'),
('assets/img/gallery/fan-meet-yogya.jpg',           'Fan meeting di Yogyakarta'),
('assets/img/gallery/awards-night.jpg',             'Malam penghargaan — Best New Band 2025');

-- -------------------------------------------------------------
-- 4H. INSERT notices
-- -------------------------------------------------------------
INSERT INTO notices (notice_number, category, title, notice_date, content) VALUES
(1, 'info',     'Pengumuman Tur Gema Nusantara 2026',
    '2026-09-01',
    'Halo Cortisans! 🎸\n\nKami dengan bangga mengumumkan **Tur Gema Nusantara 2026** yang akan menyambangi 3 kota besar di Indonesia. Pantau terus jadwal lengkapnya di halaman Konser.\n\nSampai jumpa di panggung! 🤘'),

(2, 'birthday', 'Selamat Ulang Tahun, Arya! 🎂',
    '2026-10-15',
    'Hari ini vokalis kita, **Arya**, merayakan ulang tahunnya! Kirimkan doa dan ucapan terbaik kalian melalui kolom komentar di bawah.\n\nHappy Birthday, Arya! 🎉🎤'),

(3, 'info',     'Rilis Single Baru: "Fajar Baru"',
    '2026-01-10',
    'Single utama dari album **Cahaya Terakhir** telah resmi dirilis di seluruh platform streaming digital. Dengarkan sekarang dan bagikan ke teman-teman kalian!\n\n🎧 Streaming link tersedia di halaman Diskografi.');


-- ============================================================
-- 5. QUERY VALIDASI JOIN — Pengujian Relasi FK
-- ============================================================

-- 5A. JOIN: Daftar track beserta info album-nya
SELECT
    a.id            AS album_id,
    a.title         AS album_title,
    a.release_date  AS album_release,
    t.track_number,
    t.title         AS track_title,
    t.duration,
    t.badge
FROM albums AS a
INNER JOIN tracks AS t ON t.album_id = a.id
ORDER BY a.release_date, t.track_number;

-- 5B. JOIN: Daftar order tiket beserta jadwal konsernya
SELECT
    cs.tour_title,
    cs.concert_date,
    cs.location,
    cs.venue,
    cs.ticket_status,
    tko.fullname        AS buyer_name,
    tko.ticket_category,
    tko.quantity,
    tko.payment_method,
    tko.order_status,
    tko.created_at      AS order_time
FROM concert_schedules AS cs
INNER JOIN ticket_orders AS tko ON tko.concert_id = cs.id
ORDER BY cs.concert_date, tko.created_at;

-- ============================================================
-- SELESAI — cortis_db siap digunakan.
-- ============================================================
