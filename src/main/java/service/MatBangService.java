package service;

import com.example.codegym_final3.dao.MatBangDAO;
import com.example.codegym_final3.model.MatBang;
import java.util.List;

public class MatBangService {
    private MatBangDAO matBangDAO = new MatBangDAO();

    public List<MatBang> getAll() {
        return matBangDAO.getAll();
    }

    public List<MatBang> search(String loaiVanPhong, Double giaMin, Double giaMax, Integer tang) {
        return matBangDAO.search(loaiVanPhong, giaMin, giaMax, tang);
    }

    public MatBang getById(int id) {
        return matBangDAO.getById(id);
    }

    public boolean add(MatBang matBang) {
        if (matBang.getMaMatBang() == null || matBang.getMaMatBang().isEmpty()) {
            return false;
        }
        if (matBangDAO.isMaMatBangExists(matBang.getMaMatBang())) {
            return false;
        }
        if (matBang.getDienTich() <= 0) {
            return false;
        }
        if (matBang.getGiaChoThue() < 1000000) {
            return false;
        }
        return matBangDAO.add(matBang);
    }

    public boolean delete(int id) {
        return matBangDAO.delete(id);
    }

    public boolean isMaMatBangExists(String maMatBang) {
        return matBangDAO.isMaMatBangExists(maMatBang);
    }
}