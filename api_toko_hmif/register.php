<?php
require_once 'config.php';

// Ambil data JSON dari request body
$json = file_get_contents('php://input');
$data = json_decode($json, true);

if (!$data) {
    echo json_encode([
        'status' => 'error',
        'message' => 'Invalid JSON'
    ]);
    exit();
}

$nama = $data['nama'] ?? '';
$email = $data['email'] ?? '';
$password = $data['password'] ?? '';

if (empty($nama) || empty($email) || empty($password)) {
    echo json_encode([
        'status' => 'error',
        'message' => 'Semua field harus diisi'
    ]);
    exit();
}

// Validasi email
if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
    echo json_encode([
        'status' => 'error',
        'message' => 'Format email tidak valid'
    ]);
    exit();
}

try {
    // Cek apakah email sudah terdaftar
    $stmt = $pdo->prepare("SELECT id FROM user WHERE email = :email");
    $stmt->execute(['email' => $email]);
    
    if ($stmt->fetch()) {
        echo json_encode([
            'status' => 'error',
            'message' => 'Email sudah terdaftar'
        ]);
        exit();
    }
    
    // Hash password
    $hashedPassword = password_hash($password, PASSWORD_DEFAULT);
    
    // Insert user baru
    $stmt = $pdo->prepare("INSERT INTO user (nama, email, password) VALUES (:nama, :email, :password)");
    $stmt->execute([
        'nama' => $nama,
        'email' => $email,
        'password' => $hashedPassword
    ]);
    
    echo json_encode([
        'status' => 'success',
        'message' => 'Registrasi berhasil! Silakan login.'
    ]);
    
} catch(PDOException $e) {
    echo json_encode([
        'status' => 'error',
        'message' => 'Error: ' . $e->getMessage()
    ]);
}
?>
