<?php
session_start();
require 'config/db.php'; // Pastikan koneksi ke database sudah benar

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $id = $_POST['id'];
    $username = $_POST['username'];
    $email = $_POST['email'];
    $password = $_POST['password'];
    $confirm_password = $_POST['confirm_password'];

    if ($password !== $confirm_password) {
        $error_message = "Password dan konfirmasi password tidak sama.";
    } else {
        $hashed_password = md5($password);

        $query = "SELECT * FROM users WHERE id = '$id'";
        $result = $conn->query($query);

        if ($result->num_rows > 0) {
            $error_message = "ID sudah digunakan.";
        } else {
            $query = "SELECT * FROM users WHERE email = '$email'";
            $result = $conn->query($query);

            if ($result->num_rows > 0) {
                $error_message = "Email sudah terdaftar.";
            } else {
                $query = "
                    INSERT INTO users (id, username, email, password, role) 
                    VALUES ('$id', '$username', '$email', '$hashed_password', 'user')
                ";

                if ($conn->query($query)) {
                    $_SESSION['success_message'] = "Registrasi berhasil! Silakan login.";
                    header("Location: login.php");
                    exit;
                } else {
                    $error_message = "Terjadi kesalahan saat registrasi. Silakan coba lagi.";
                }
            }
        }
    }
}
?>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registrasi Pengguna</title>
    <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Source+Sans+Pro:300,400,400i,700&display=fallback">
    <link rel="stylesheet" href=" plugins/fontawesome-free/css/all.min.css">
    <link rel="stylesheet" href=" dist/css/adminlte.min.css">
    <style>
        body, html {
            height: 100%;
            margin: 0;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .container-fluid {
            width: 100%;
            display: flex;
            justify-content: center;
        }

        .card {
            width: 100%;
            max-width: 500px;
        }
    </style>
</head>
<body>
    <div class="content">
        <div class="container-fluid">
            <div class="row justify-content-center">
                <div class="col-md-12">
                    <div class="card card-primary">
                        <div class="card-header">
                            <h3 class="card-title">Form Registrasi Pengguna</h3>
                        </div>
                        <form action="" method="POST">
                            <div class="card-body">
                                <?php if (isset($error_message)): ?>
                                    <div class="alert alert-danger"><?= $error_message; ?></div>
                                <?php elseif (isset($_SESSION['success_message'])): ?>
                                    <div class="alert alert-success"><?= $_SESSION['success_message']; unset($_SESSION['success_message']); ?></div>
                                <?php endif; ?>

                                <div class="form-group">
                                    <label for="id">NIK</label>
                                    <input type="number" name="id" class="form-control" required>
                                </div>
                                <div class="form-group">
                                    <label for="username">Username</label>
                                    <input type="text" name="username" class="form-control" required>
                                </div>
                                <div class="form-group">
                                    <label for="email">Email</label>
                                    <input type="email" name="email" class="form-control" required>
                                </div>
                                <div class="form-group">
                                    <label for="password">Password</label>
                                    <input type="password" name="password" class="form-control" required>
                                </div>
                                <div class="form-group">
                                    <label for="confirm_password">Konfirmasi Password</label>
                                    <input type="password" name="confirm_password" class="form-control" required>
                                </div>
                            </div>
                            <div class="card-footer">
                                <button type="submit" class="btn btn-primary">Daftar</button>
                                <a href="login.php" class="btn btn-secondary">Login</a>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src=" plugins/jquery/jquery.min.js"></script>
    <script src=" plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
    <script src=" dist/js/adminlte.min.js"></script>
</body>
</html>
