package com.example.codegym_final3.controller;

import com.example.codegym_final3.model.MatBang;
import service.MatBangService;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDate;

@WebServlet(name = "matBangAdd", value = "/mat-bang-add")
public class MatBangAddServlet extends HttpServlet {
    private MatBangService service = new MatBangService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String maMatBang = request.getParameter("maMatBang");
        String dienTichStr = request.getParameter("dienTich");
        String trangThai = request.getParameter("trangThai");
        String tangStr = request.getParameter("tang");
        String loaiVanPhong = request.getParameter("loaiVanPhong");
        String moTaChiTiet = request.getParameter("moTaChiTiet");
        String giaChoThueStr = request.getParameter("giaChoThue");
        String ngayBatDauStr = request.getParameter("ngayBatDau");
        String ngayKetThucStr = request.getParameter("ngayKetThuc");

        try {
            MatBang matBang = new MatBang(
                    maMatBang,
                    Double.parseDouble(dienTichStr),
                    trangThai,
                    Integer.parseInt(tangStr),
                    loaiVanPhong,
                    moTaChiTiet,
                    Double.parseDouble(giaChoThueStr),
                    LocalDate.parse(ngayBatDauStr),
                    LocalDate.parse(ngayKetThucStr)
            );

            if (service.add(matBang)) {
                response.sendRedirect(request.getContextPath() + "/mat-bang");
            } else {
                if (service.isMaMatBangExists(maMatBang)) {
                    request.setAttribute("error", "Mã mặt bằng '" + maMatBang + "' đã tồn tại! Vui lòng chọn mã khác.");
                } else {
                    request.setAttribute("error", "Thêm mặt bằng thất bại! Vui lòng kiểm tra lại dữ liệu.");
                }
                request.getRequestDispatcher("/WEB-INF/views/form.jsp").forward(request, response);
            }
        } catch (Exception e) {
            request.setAttribute("error", "Lỗi: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/form.jsp").forward(request, response);
        }
    }
}