package com.example.event_plateforme_backend.utils;

import org.hibernate.engine.spi.SharedSessionContractImplementor;
import org.hibernate.id.IdentifierGenerator;

import java.io.Serializable;
import java.time.Instant;
import java.util.concurrent.atomic.AtomicLong;

public class TimestampCounterGenerator implements IdentifierGenerator {

    private static final AtomicLong counter = new AtomicLong(0);
    private static final int MAX_ID_LENGTH = 10; // Set max length for the ID

    @Override
    public Serializable generate(SharedSessionContractImplementor session, Object object) {
        // Get the current timestamp in milliseconds
        long timestamp = Instant.now().toEpochMilli();

        // Increment the counter for uniqueness
        long currentCounter = counter.incrementAndGet();

        // Combine timestamp and counter, ensuring the total length doesn't exceed MAX_ID_LENGTH
        long id = timestamp % (long) Math.pow(10, MAX_ID_LENGTH);  // Use modulus to ensure the length

        // Optionally, combine with the counter for extra uniqueness
        id = id * 1000 + currentCounter % 10000;  // Adjust counter scale to fit within limits

        return id; // Return as long
    }
}
