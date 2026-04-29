package com.example.codegym_final3.dao;

import com.example.codegym_final3.model.MatBang;
import util.DatabaseUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MatBangDAO {

    public List<MatBang> getAll() {
        List<MatBang> list = new ArrayList<>();
        String sql = "SELECT * FROM mat_bang ORDER BY id DESC";

        try (Connection conn = DatabaseUtil.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                list.add(mapResultSetToMatBang(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<MatBang> search(String loaiVanPhong, Double giaMin, Double giaMax, Integer tang) {
        List<MatBang> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT * FROM mat_bang WHERE 1=1");

        if (loaiVanPhong != null && !loaiVanPhong.isEmpty()) {
            sql.append(" AND loai_van_phong = ?");
        }
        if (giaMin != null) {
            sql.append(" AND gia_cho_thue >= ?");
        }
        if (giaMax != null) {
            sql.append(" AND gia_cho_thue <= ?");
        }
        if (tang != null) {
            sql.append(" AND tang = ?");
        }
        sql.append(" ORDER BY id DESC");

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql.toString())) {

            int index = 1;
            if (loaiVanPhong != null && !loaiVanPhong.isEmpty()) {
                pstmt.setString(index++, loaiVanPhong);
            }
            if (giaMin != null) {
                pstmt.setDouble(index++, giaMin);
            }
            if (giaMax != null) {
                pstmt.setDouble(index++, giaMax);
            }
            if (tang != null) {
                pstmt.setInt(index++, tang);
            }

            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    list.add(mapResultSetToMatBang(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public MatBang getById(int id) {
        String sql = "SELECT * FROM mat_bang WHERE id = ?";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, id);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToMatBang(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean add(MatBang matBang) {
        String sql = "INSERT INTO mat_bang (ma_mat_bang, dien_tich, trang_thai, tang, loai_van_phong, " +
                "mo_ta_chi_tiet, gia_cho_thue, ngay_bat_dau, ngay_ket_thuc) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, matBang.getMaMatBang());
            pstmt.setDouble(2, matBang.getDienTich());
            pstmt.setString(3, matBang.getTrangThai());
            pstmt.setInt(4, matBang.getTang());
            pstmt.setString(5, matBang.getLoaiVanPhong());
            pstmt.setString(6, matBang.getMoTaChiTiet());
            pstmt.setDouble(7, matBang.getGiaChoThue());
            pstmt.setDate(8, java.sql.Date.valueOf(matBang.getNgayBatDauData()));
            pstmt.setDate(9, java.sql.Date.valueOf(matBang.getNgayKetThucData()));

            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Lỗi thêm mặt bằng:");
            e.printStackTrace();
        }
        return false;
    }

    public boolean delete(int id) {
        String sql = "DELETE FROM mat_bang WHERE id = ?";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, id);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    private MatBang mapResultSetToMatBang(ResultSet rs) throws SQLException {
        MatBang matBang = new MatBang();
        matBang.setId(rs.getInt("id"));
        matBang.setMaMatBang(rs.getString("ma_mat_bang"));
        matBang.setDienTich(rs.getDouble("dien_tich"));
        matBang.setTrangThai(rs.getString("trang_thai"));
        matBang.setTang(rs.getInt("tang"));
        matBang.setLoaiVanPhong(rs.getString("loai_van_phong"));
        matBang.setMoTaChiTiet(rs.getString("mo_ta_chi_tiet"));
        matBang.setGiaChoThue(rs.getDouble("gia_cho_thue"));
        matBang.setNgayBatDau(rs.getDate("ngay_bat_dau").toLocalDate());
        matBang.setNgayKetThuc(rs.getDate("ngay_ket_thuc").toLocalDate());
        return matBang;
    }

    public boolean isMaMatBangExists(String maMatBang) {
        String sql = "SELECT COUNT(*) as count FROM mat_bang WHERE ma_mat_bang = ?";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, maMatBang);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("count") > 0;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}