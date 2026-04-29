<%--
  Created by IntelliJ IDEA.
  User: Hai Trieu
  Date: 4/29/2026
  Time: 8:31 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Danh Sách Mặt Bằng - IComplex</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body {
      background-color: #f8f9fa;
      padding: 20px 0;
    }
    .container-main {
      background-color: white;
      border-radius: 8px;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
      padding: 30px;
      margin-top: 20px;
    }
    .btn-add {
      margin-bottom: 20px;
    }
    .table-header {
      background-color: #e9ecef;
      font-weight: bold;
    }
    .btn-delete {
      color: white;
    }
    .search-section {
      background-color: #f8f9fa;
      padding: 20px;
      border-radius: 8px;
      margin-bottom: 20px;
    }
  </style>
</head>
<body>
<div class="container">
  <div class="container-main">
    <h1 class="mb-4">
      <i class="bi bi-building"></i> Danh Sách Mặt Bằng Cho Thuê
    </h1>

    <a href="${pageContext.request.contextPath}/mat-bang-form" class="btn btn-primary btn-add">
      <i class="bi bi-plus-circle"></i> Thêm Mặt Bằng
    </a>

    <div class="search-section">
      <h5>Tìm Kiếm</h5>
      <form method="get" action="${pageContext.request.contextPath}/mat-bang" class="row g-3">
        <div class="col-md-4">
          <label for="loaiVanPhong" class="form-label">Loại Văn Phòng</label>
          <select class="form-select" id="loaiVanPhong" name="loaiVanPhong">
            <option value="">-- Chọn loại --</option>
            <option value="Cho thuê">Cho thuê</option>
            <option value="Hạ tầng">Hạ tầng</option>
            <option value="Đầy đủ">Đầy đủ</option>
          </select>
        </div>
        <div class="col-md-4">
          <label for="tang" class="form-label">Tầng</label>
          <input type="number" class="form-control" id="tang" name="tang" placeholder="Nhập tầng">
        </div>
        <div class="col-md-4">
          <label for="gia" class="form-label">Giá Cho Thuê (VND)</label>
          <input type="number" class="form-control" id="gia" name="gia" placeholder="Nhập giá">
        </div>
        <div class="col-12">
          <button type="submit" class="btn btn-info">
            <i class="bi bi-search"></i> Tìm Kiếm
          </button>
          <a href="${pageContext.request.contextPath}/mat-bang" class="btn btn-secondary">
            <i class="bi bi-arrow-clockwise"></i> Reset
          </a>
        </div>
      </form>
    </div>

    <div class="table-responsive">
      <table class="table table-hover table-bordered">
        <thead>
        <tr class="table-header">
          <th>Mã Mặt Bằng</th>
          <th>Diện Tích (m²)</th>
          <th>Trạng Thái</th>
          <th>Tầng</th>
          <th>Loại VP</th>
          <th>Giá Cho Thuê (VND)</th>
          <th>Ngày Bắt Đầu</th>
          <th>Ngày Kết Thúc</th>
          <th>Hành Động</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="mb" items="${matBangs}">
          <tr>
            <td><strong>${mb.maMatBang}</strong></td>
            <td>${mb.dienTich}</td>
            <td>
              <span class="badge bg-success">${mb.trangThai}</span>
            </td>
            <td>${mb.tang}</td>
            <td>${mb.loaiVanPhong}</td>
            <td>
              <fmt:formatNumber value="${mb.giaChoThue}" type="number" groupingUsed="true"/>
            </td>
            <td>
                ${mb.ngayBatDau}
            </td>
            <td>
                ${mb.ngayKetThuc}
            </td>
            <td>
              <button class="btn btn-sm btn-danger btn-delete"
                      onclick="confirmDelete('${mb.id}', '${mb.maMatBang}')">
                <i class="bi bi-trash"></i> Xóa
              </button>
            </td>
          </tr>
        </c:forEach>
        </tbody>
      </table>
      <c:if test="${empty matBangs}">
        <div class="alert alert-info text-center">
          Không có mặt bằng nào phù hợp với tiêu chí tìm kiếm.
        </div>
      </c:if>
    </div>
  </div>
</div>

<script>
  function confirmDelete(id, maMb) {
    if (confirm('Bạn có chắc chắn muốn xóa mặt bằng ' + maMb + '?')) {
      window.location.href = '${pageContext.request.contextPath}/mat-bang-delete?id=' + id;
    }
  }
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>