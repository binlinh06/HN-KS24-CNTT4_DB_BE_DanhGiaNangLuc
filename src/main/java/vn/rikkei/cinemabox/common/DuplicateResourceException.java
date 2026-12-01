package vn.rikkei.cinemabox.common;

/** Ném ra khi trùng dữ liệu duy nhất (ví dụ email khách hàng đã tồn tại). */
public class DuplicateResourceException extends RuntimeException {

    public DuplicateResourceException(String message) {
        super(message);
    }
}
