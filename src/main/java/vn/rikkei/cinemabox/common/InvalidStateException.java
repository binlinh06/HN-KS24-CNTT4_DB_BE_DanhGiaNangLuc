package vn.rikkei.cinemabox.common;

/** Ném ra khi thao tác không hợp lệ với trạng thái hiện tại của bản ghi (ví dụ huỷ vé đã huỷ). */
public class InvalidStateException extends RuntimeException {

    public InvalidStateException(String message) {
        super(message);
    }
}
