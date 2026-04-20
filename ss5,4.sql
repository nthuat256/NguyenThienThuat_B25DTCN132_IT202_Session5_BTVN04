/* ============================================================================
   BÀI TOÁN NGHIỆP VỤ CSKH: 
   Lọc danh sách các đơn hàng thất bại dựa trên một tập hợp các nguyên nhân.
   
   GIẢI PHÁP TỐI ƯU CHỌN LỌC: Sử dụng toán tử tập hợp IN (...)
   - Clean Code: Ngắn gọn, rành mạch, không bị lặp chữ "cancel_reason =".
   - Khả năng mở rộng: Rất tốt. Thêm bao nhiêu nguyên nhân cũng chỉ cần phẩy nối tiếp.
   - Hiệu năng (Performance): Trình biên dịch SQL tối ưu tìm kiếm nhị phân với IN
     tốt hơn rất nhiều so với việc dùng nhiều toán tử OR liên tiếp.
============================================================================ */


/* ============================================================================
   [QUAN TRỌNG] XỬ LÝ BẪY Ở TẦNG BACKEND (TRƯỚC KHI GỌI SQL):
   Nếu Client/App mạng chập chờn và gửi xuống một mảng rỗng (không có nguyên nhân),
   việc nhét mảng rỗng vào IN () sẽ làm sập Database với lỗi Syntax Error.
   
   -> Giải pháp Pseudo-code ở Backend (NodeJS/Java/PHP...):
      if (reasonList == null || reasonList.length == 0) {
          return []; // Trả về rỗng luôn, KHÔNG GỌI CÂU SQL BÊN DƯỚI NỮA!
      }
============================================================================ */


-- CÂU LỆNH SQL THỰC THI CHUẨN MỰC
SELECT 
    order_id, 
    customer_id, 
    total_amount, 
    cancel_reason, 
    created_at
FROM Orders

-- Lọc dữ liệu thông minh bằng mảng từ khóa
WHERE cancel_reason IN (
    'KHACH_HUY', 
    'QUAN_DONG_CUA', 
    'KHONG_CO_TAI_XE', 
    'BOM_HANG'
)

-- Sắp xếp giảm dần theo thời gian tạo (created_at) 
-- Giúp nhân viên CSKH luôn nhìn thấy và xử lý các đơn vừa bị hủy mới nhất
ORDER BY created_at DESC;