package com.example.codegym_final3.controller;

import com.example.codegym_final3.model.MatBang;
import service.MatBangService;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "matBangList", value = "/mat-bang")
public class MatBangListServlet extends HttpServlet {
    private MatBangService service = new MatBangService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String loaiVanPhong = request.getParameter("loaiVanPhong");
        String tangStr = request.getParameter("tang");
        String giaStr = request.getParameter("gia");

        List<MatBang> list;

        if ((loaiVanPhong != null && !loaiVanPhong.isEmpty()) ||
                tangStr != null || giaStr != null) {
            Integer tang = tangStr != null && !tangStr.isEmpty() ? Integer.parseInt(tangStr) : null;
            Double gia = giaStr != null && !giaStr.isEmpty() ? Double.parseDouble(giaStr) : null;
            list = service.search(loaiVanPhong, null, gia, tang);
        } else {
            list = service.getAll();
        }

        request.setAttribute("matBangs", list);
        request.getRequestDispatcher("/WEB-INF/views/list.jsp").forward(request, response);
    }
}