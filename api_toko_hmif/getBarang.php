<?php
require_once 'config.php';

try {
    // Cek apakah ada parameter ID untuk get barang by ID
    $id = $_GET['id'] ?? null;
    
    if ($id) {
        // Get barang by ID
        $stmt = $pdo->prepare("SELECT * FROM barang WHERE id = :id");
        $stmt->execute(['id' => $id]);
        $barang = $stmt->fetch(PDO::FETCH_ASSOC);
        
        if ($barang) {
            echo json_encode([
                'status' => 'success',
                'data' => $barang
            ]);
        } else {
            echo json_encode([
                'status' => 'error',
                'message' => 'Barang tidak ditemukan'
            ]);
        }
    } else {
        // Get all barang
        $stmt = $pdo->query("SELECT * FROM barang ORDER BY id ASC");
        $barang = $stmt->fetchAll(PDO::FETCH_ASSOC);
        
        echo json_encode([
            'status' => 'success',
            'data' => $barang
        ]);
    }
    
} catch(PDOException $e) {
    echo json_encode([
        'status' => 'error',
        'message' => 'Error: ' . $e->getMessage()
    ]);
}
?>
