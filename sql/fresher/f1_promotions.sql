-- F1. Lệnh CREATE TABLE promotions (xem đề). Chỉ tạo bảng promotions, không sửa bảng có sẵn.
CREATE TABLE promotions (
    id          BIGINT AUTO_INCREMENT PRIMARY KEY,
    code BIGINT  VARCHAR(20)  NOT NULL,
    discount_precent    INT    NOT NULL,
    movie_id BIGINT ,
    valid_from DATE,
    valid_to DATE ,
    created_at  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_promotions_movie          FOREIGN KEY (movie_id)    REFERENCES movies (id),
    CONSTRAINT ck_promotions_discount_precent         CHECK (discount_precent BETWEEN 1 AND 50),
    CONSTRAINT uq_promotions_customer_movie UNIQUE (customer_id, movie_id)
);