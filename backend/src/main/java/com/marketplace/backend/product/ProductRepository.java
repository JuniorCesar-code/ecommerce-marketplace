package com.marketplace.backend.product;

import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

// Talks to the "products" table. Spring builds the SQL from the method names.
public interface ProductRepository extends JpaRepository<Product, Long> {

    // Name contains the text (case does not matter)
    List<Product> findByNameContainingIgnoreCase(String search);

    // Belongs to this category
    List<Product> findByCategoryId(Long categoryId);

    // Both: in this category AND name contains the text
    List<Product> findByCategoryIdAndNameContainingIgnoreCase(Long categoryId, String search);
}