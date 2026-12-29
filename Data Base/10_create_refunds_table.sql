
USE online_kitchen;

CREATE TABLE refunds (
    refund_id INT AUTO_INCREMENT PRIMARY KEY,
    payment_id INT NOT NULL,
    refund_amount DECIMAL(10,2) NOT NULL,
    deduction_amount DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    refund_reason VARCHAR(255),
    refund_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    requested_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    processed_at DATETIME,

    CONSTRAINT fk_refund_payment
    FOREIGN KEY (payment_id)
    REFERENCES payments(payment_id)
);

SHOW TABLES;

DESCRIBE refunds;
