package vn.rikkei.cinemabox.common;

/** Ném ra khi suất chiếu không còn đủ ghế trống cho số vé yêu cầu. */
public class NotEnoughSeatsException extends RuntimeException {

    public NotEnoughSeatsException(String message) {
        super(message);
    }
}
