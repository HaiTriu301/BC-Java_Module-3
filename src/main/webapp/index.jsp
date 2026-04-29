<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>IComplex - Hệ Thống Quản Lý Mặt Bằng</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .welcome-container {
            background-color: white;
            border-radius: 10px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
            padding: 50px;
            text-align: center;
        }
        .welcome-container h1 {
            color: #667eea;
            margin-bottom: 20px;
        }
        .welcome-container p {
            color: #666;
            margin-bottom: 30px;
            font-size: 18px;
        }
        .btn-group-custom {
            display: flex;
            gap: 15px;
            justify-content: center;
        }
    </style>
</head>
<body>
<div class="welcome-container">
    <h1><i class="bi bi-building"></i> IComplex</h1>
    <p>Hệ Thống Quản Lý Mặt Bằng Cho Thuê</p>

    <div class="btn-group-custom">
        <a href="${pageContext.request.contextPath}/mat-bang" class="btn btn-primary btn-lg">
            <i class="bi bi-list"></i> Danh Sách Mặt Bằng
        </a>
        <a href="${pageContext.request.contextPath}/mat-bang-form" class="btn btn-success btn-lg">
            <i class="bi bi-plus-circle"></i> Thêm Mặt Bằng
        </a>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>