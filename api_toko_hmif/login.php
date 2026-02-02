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

$email = $data['email'] ?? '';
$password = $data['password'] ?? '';

if (empty($email) || empty($password)) {
    echo json_encode([
        'status' => 'error',
        'message' => 'Email dan password harus diisi'
    ]);
    exit();
}

try {
    $stmt = $pdo->prepare("SELECT * FROM user WHERE email = :email");
    $stmt->execute(['email' => $email]);
    $user = $stmt->fetch(PDO::FETCH_ASSOC);
    
    // Cek password - support plain text dan hash
    if ($user) {
        $passwordMatch = false;
        
        // Cek apakah password di database adalah hash atau plain text
        if (password_verify($password, $user['password'])) {
            // Password match dengan hash
            $passwordMatch = true;
        } elseif ($password === $user['password']) {
            // Password match plain text (untuk development)
            $passwordMatch = true;
        }
        
        if ($passwordMatch) {
            // Login berhasil
            unset($user['password']); // Hapus password dari response
            
            echo json_encode([
                'status' => 'success',
                'message' => 'Login berhasil',
                'data' => $user
            ]);
        } else {
            echo json_encode([
                'status' => 'error',
                'message' => 'Email atau password salah'
            ]);
        }
    } else {
        echo json_encode([
            'status' => 'error',
            'message' => 'Email atau password salah'
        ]);
    }
} catch(PDOException $e) {
    echo json_encode([
        'status' => 'error',
        'message' => 'Error: ' . $e->getMessage()
    ]);
}
?>
