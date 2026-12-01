package vn.rikkei.cinemabox.common;

/** Ném ra khi tham số đầu vào không hợp lệ (ví dụ page âm, size ngoài 1..20). */
public class BadRequestException extends RuntimeException {

    public BadRequestException(String message) {
        super(message);
    }
}
