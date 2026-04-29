function validateForm() {
    let isValid = true;
    clearErrors();

    const maMatBang = document.getElementById('maMatBang').value;
    const maMbPattern = /^[A-Z0-9]{2,}(-[A-Z0-9]{2,})*$/;
    if (!maMatBang) {
        showError('maMatBang', 'Mã mặt bằng không được để trống');
        isValid = false;
    } else if (!maMbPattern.test(maMatBang)) {
        showError('maMatBang', 'Định dạng không hợp lệ (Ví dụ: MB1-AA-01)');
        isValid = false;
    }


    const dienTich = parseFloat(document.getElementById('dienTich').value);
    if (!dienTich) {
        showError('dienTich', 'Diện tích không được để trống');
        isValid = false;
    } else if (dienTich <= 20) {
        showError('dienTich', 'Diện tích phải lớn hơn 20m²');
        isValid = false;
    }

    const trangThai = document.getElementById('trangThai').value;
    if (!trangThai) {
        showError('trangThai', 'Vui lòng chọn trạng thái');
        isValid = false;
    }

    const tang = parseInt(document.getElementById('tang').value);
    if (!tang) {
        showError('tang', 'Tầng không được để trống');
        isValid = false;
    } else if (tang < 1 || tang > 15) {
        showError('tang', 'Tầng phải từ 1 đến 15');
        isValid = false;
    }

    const loaiVanPhong = document.getElementById('loaiVanPhong').value;
    if (!loaiVanPhong) {
        showError('loaiVanPhong', 'Vui lòng chọn loại văn phòng');
        isValid = false;
    }

    const giaChoThue = parseFloat(document.getElementById('giaChoThue').value);
    if (!giaChoThue) {
        showError('giaChoThue', 'Giá cho thuê không được để trống');
        isValid = false;
    } else if (giaChoThue < 1000000) {
        showError('giaChoThue', 'Giá tối thiểu là 1.000.000 VND');
        isValid = false;
    }

    const ngayBatDau = document.getElementById('ngayBatDau').value;
    if (!ngayBatDau) {
        showError('ngayBatDau', 'Ngày bắt đầu không được để trống');
        isValid = false;
    }

    const ngayKetThuc = document.getElementById('ngayKetThuc').value;
    if (!ngayKetThuc) {
        showError('ngayKetThuc', 'Ngày kết thúc không được để trống');
        isValid = false;
    }

    if (ngayBatDau && ngayKetThuc && isValid) {
        const startDate = new Date(ngayBatDau);
        const endDate = new Date(ngayKetThuc);
        const diffTime = endDate - startDate;
        const diffMonths = diffTime / (1000 * 60 * 60 * 24 * 30);

        if (diffMonths < 6) {
            showError('ngayKetThuc', 'Ngày kết thúc phải ít nhất 6 tháng sau ngày bắt đầu');
            isValid = false;
        }
    }

    if (isValid) {
        checkMaMatBangExists(maMatBang);
    }
}

function checkMaMatBangExists(maMatBang) {
    document.getElementById('matBangForm').submit();
}

function showError(fieldId, message) {
    const errorElement = document.getElementById(fieldId + 'Error');
    if (errorElement) {
        errorElement.textContent = message;
        document.getElementById(fieldId).classList.add('is-invalid');
    }
}

function clearErrors() {
    const errorElements = document.querySelectorAll('.invalid-feedback');
    errorElements.forEach(element => {
        element.textContent = '';
    });

    const invalidInputs = document.querySelectorAll('.is-invalid');
    invalidInputs.forEach(input => {
        input.classList.remove('is-invalid');
    });
}