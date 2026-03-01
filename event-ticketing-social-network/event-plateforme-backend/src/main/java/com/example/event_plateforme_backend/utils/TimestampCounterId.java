package com.example.event_plateforme_backend.utils;

import org.hibernate.annotations.IdGeneratorType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;

@IdGeneratorType(TimestampCounterGenerator.class) // Link to generator
@Retention(RetentionPolicy.RUNTIME)
public @interface TimestampCounterId {}