package com.example.event_plateforme_backend.event;

import com.example.event_plateforme_backend.utils.TextUtils;
import jakarta.persistence.criteria.*;
import org.springframework.data.jpa.domain.Specification;
import java.util.ArrayList;
import java.util.List;

public class EventSpecification {

    public static Specification<Event> search(String location, String title, List<String> categories) {
        return (Root<Event> root, CriteriaQuery<?> query, CriteriaBuilder cb) -> {
            List<Predicate> predicates = new ArrayList<>();

            if (title != null && !title.isBlank()) {
                String[] words = title.toLowerCase().split("\\s+"); // Split on spaces

                for (String word : words) {
                    if (!word.isBlank()) {
                        String normalized = TextUtils.normalize(word);
                        predicates.add(
                            cb.like(cb.lower(root.get("eventTitle")), "%" + normalized + "%")
                        );
                    }
                }
            }

            if (location != null && !location.isBlank()) {
                Predicate locationPredicate = cb.like(
                        cb.lower(root.get("eventLocation")),
                        "%" + location.toLowerCase() + "%"
                );
                predicates.add(locationPredicate);
            }

            if (categories != null && !categories.isEmpty()) {
                Expression<String> categoryField = cb.lower(root.get("eventCategory"));
                CriteriaBuilder.In<String> inClause = cb.in(categoryField);
                for (String category : categories) {
                    inClause.value(category.toLowerCase());
                }
                predicates.add(inClause);
            }

            return cb.and(predicates.toArray(new Predicate[0]));
        };
    }
}

