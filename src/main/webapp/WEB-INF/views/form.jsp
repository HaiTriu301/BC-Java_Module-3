<%--
  Created by IntelliJ IDEA.
  User: Hai Trieu
  Date: 4/29/2026
  Time: 8:31 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Thêm Mặt Bằng - IComplex</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body {
      background-color: #f8f9fa;
      padding: 20px 0;
    }
    .form-container {
      background-color: white;
      border-radius: 8px;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
      padding: 30px;
      margin-top: 20px;
    }
    .required::after {
      content: " *";
      color: red;
    }
    .form-section-title {
      background-color: #e9ecef;
      padding: 10px 15px;
      border-radius: 4px;
      font-weight: bold;
      margin-top: 20px;
      margin-bottom: 15px;
    }
  </style>
</head>
<body>
<div class="container">
  <div class="form-container">
    <h1 class="mb-4">
      <i class="bi bi-plus-circle"></i> Thêm Mặt Bằng Mới
    </h1>

    <c:if test="${not empty error}">
      <div class="alert alert-danger alert-dismissible fade show" role="alert">
          ${error}
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
      </div>
    </c:if>

    <form id="matBangForm" action="${pageContext.request.contextPath}/mat-bang-add" method="post" novalidate>
      <div class="form-section-title">Thông Tin Bên Client Side</div>
      <div class="row">
        <div class="col-md-6 mb-3">
          <label for="maMatBang" class="form-label required">Mã Mặt Bằng</label>
          <input type="text" class="form-control" id="maMatBang" name="maMatBang"
                 placeholder="Ví dụ: MB1-AA-01" required>
          <small class="text-muted">Định dạng: XXX-XX-XX với X là số hoặc chữ cái việt hoa</small>
          <div class="invalid-feedback" id="maMatBangError"></div>
        </div>
        <div class="col-md-6 mb-3">
          <label for="dienTich" class="form-label required">Diện Tích (m²)</label>
          <input type="number" class="form-control" id="dienTich" name="dienTich"
                 placeholder="Nhập diện tích" step="0.01" required>
          <small class="text-muted">Diện tích phải > 20m²</small>
          <div class="invalid-feedback" id="dienTichError"></div>
        </div>
      </div>

      <div class="row">
        <div class="col-md-6 mb-3">
          <label for="trangThai" class="form-label required">Trạng Thái</label>
          <select class="form-select" id="trangThai" name="trangThai" required>
            <option value="">-- Chọn trạng thái --</option>
            <option value="Trống">Trống</option>
            <option value="Hạ tầng">Hạ tầng</option>
            <option value="Đầy đủ">Đầy đủ</option>
          </select>
          <div class="invalid-feedback" id="trangThaiError"></div>
        </div>
        <div class="col-md-6 mb-3">
          <label for="tang" class="form-label required">Tầng</label>
          <input type="number" class="form-control" id="tang" name="tang"
                 placeholder="Nhập tầng" min="1" required>
          <small class="text-muted">15 tầng tối đa</small>
          <div class="invalid-feedback" id="tangError"></div>
        </div>
      </div>

      <div class="mb-3">
        <label for="loaiVanPhong" class="form-label required">Loại Văn Phòng</label>
        <select class="form-select" id="loaiVanPhong" name="loaiVanPhong" required>
          <option value="">-- Chọn loại --</option>
          <option value="Văn phòng chia sẻ">Văn phòng cho chia sẻ</option>
          <option value="Văn phòng trọn gói">Văn phòng trọn gói</option>
        </select>
        <div class="invalid-feedback" id="loaiVanPhongError"></div>
      </div>

      <div class="form-section-title">Thông Tin Bên Server Side</div>
      <div class="mb-3">
        <label for="moTaChiTiet" class="form-label">Mô Tả Chi Tiết</label>
        <textarea class="form-control" id="moTaChiTiet" name="moTaChiTiet" rows="4"
                  placeholder="Nhập mô tả chi tiết về mặt bằng"></textarea>
      </div>

      <div class="row">
        <div class="col-md-6 mb-3">
          <label for="giaChoThue" class="form-label required">Giá Cho Thuê (VND)</label>
          <input type="number" class="form-control" id="giaChoThue" name="giaChoThue"
                 placeholder="Nhập giá" min="0" required>
          <small class="text-muted">Giá tối thiểu: 1.000.000 VND</small>
          <div class="invalid-feedback" id="giaChoThueError"></div>
        </div>
      </div>

      <div class="row">
        <div class="col-md-6 mb-3">
          <label for="ngayBatDau" class="form-label required">Ngày Bắt Đầu</label>
          <input type="date" class="form-control" id="ngayBatDau" name="ngayBatDau" required>
          <div class="invalid-feedback" id="ngayBatDauError"></div>
        </div>
        <div class="col-md-6 mb-3">
          <label for="ngayKetThuc" class="form-label required">Ngày Kết Thúc</label>
          <input type="date" class="form-control" id="ngayKetThuc" name="ngayKetThuc" required>
          <small class="text-muted">Ít nhất là 6 tháng sau ngày bắt đầu</small>
          <div class="invalid-feedback" id="ngayKetThucError"></div>
        </div>
      </div>

      <!-- Buttons -->
      <div class="mt-4">
        <button type="button" class="btn btn-primary" onclick="validateForm()">
          <i class="bi bi-save"></i> Lưu
        </button>
        <a href="${pageContext.request.contextPath}/mat-bang" class="btn btn-secondary">
          <i class="bi bi-x-circle"></i> Hủy
        </a>
      </div>
    </form>
  </div>
</div>

<script src="${pageContext.request.contextPath}/js/validation.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>