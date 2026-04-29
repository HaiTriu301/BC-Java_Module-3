package com.example.codegym_final3.model;

import java.io.Serializable;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;

public class MatBang implements Serializable {
    private int id;
    private String maMatBang;
    private double dienTich;
    private String trangThai;
    private int tang;
    private String loaiVanPhong;
    private String moTaChiTiet;
    private double giaChoThue;
    private LocalDate ngayBatDauData;
    private LocalDate ngayKetThucData;

    public MatBang() {
    }

    public MatBang(String maMatBang, double dienTich, String trangThai, int tang,
                   String loaiVanPhong, String moTaChiTiet, double giaChoThue,
                   LocalDate ngayBatDau, LocalDate ngayKetThuc) {
        this.maMatBang = maMatBang;
        this.dienTich = dienTich;
        this.trangThai = trangThai;
        this.tang = tang;
        this.loaiVanPhong = loaiVanPhong;
        this.moTaChiTiet = moTaChiTiet;
        this.giaChoThue = giaChoThue;
        this.ngayBatDauData = ngayBatDau;
        this.ngayKetThucData = ngayKetThuc;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getMaMatBang() {
        return maMatBang;
    }

    public void setMaMatBang(String maMatBang) {
        this.maMatBang = maMatBang;
    }

    public double getDienTich() {
        return dienTich;
    }

    public void setDienTich(double dienTich) {
        this.dienTich = dienTich;
    }

    public String getTrangThai() {
        return trangThai;
    }

    public void setTrangThai(String trangThai) {
        this.trangThai = trangThai;
    }

    public int getTang() {
        return tang;
    }

    public void setTang(int tang) {
        this.tang = tang;
    }

    public String getLoaiVanPhong() {
        return loaiVanPhong;
    }

    public void setLoaiVanPhong(String loaiVanPhong) {
        this.loaiVanPhong = loaiVanPhong;
    }

    public String getMoTaChiTiet() {
        return moTaChiTiet;
    }

    public void setMoTaChiTiet(String moTaChiTiet) {
        this.moTaChiTiet = moTaChiTiet;
    }

    public double getGiaChoThue() {
        return giaChoThue;
    }

    public void setGiaChoThue(double giaChoThue) {
        this.giaChoThue = giaChoThue;
    }

    public LocalDate getNgayBatDauData() { return ngayBatDauData; }
    public LocalDate getNgayKetThucData() { return ngayKetThucData; }

    public void setNgayBatDau(LocalDate ngayBatDau) {
        this.ngayBatDauData = ngayBatDau;
    }

    public void setNgayKetThuc(LocalDate ngayKetThuc) {
        this.ngayKetThucData = ngayKetThuc;
    }

    public String getNgayBatDau() {
        return ngayBatDauData != null ? ngayBatDauData.format(DateTimeFormatter.ofPattern("dd/MM/yyyy")) : "";
    }

    public String getNgayKetThuc() {
        return ngayKetThucData != null ? ngayKetThucData.format(DateTimeFormatter.ofPattern("dd/MM/yyyy")) : "";
    }
}