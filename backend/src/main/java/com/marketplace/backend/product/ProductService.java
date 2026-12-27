package com.marketplace.backend.product;

import org.springframework.stereotype.Service;
import java.util.List;
import java.util.Optional;

@Service
public class ProductService {

    private final ProductRepository productRepository;

    public ProductService(ProductRepository productRepository) {
        this.productRepository = productRepository;
    }

    public List<Product> getAllProducts() {
        return productRepository.findAll();
    }

    public Optional<Product> getProductById(Long id) {
        return productRepository.findById(id);
    }

    // Picks the right repository question depending on which filters are given.
    // search: text in the product name (optional), categoryId: category (optional)
    public List<Product> searchProducts(String search, Long categoryId) {
        // Treat empty or only-spaces text like "no search"
        boolean hasSearch = search != null && !search.isBlank();
        boolean hasCategory = categoryId != null;

        if (hasSearch && hasCategory) {
            return productRepository.findByCategoryIdAndNameContainingIgnoreCase(categoryId, search.trim());
        }
        if (hasSearch) {
            return productRepository.findByNameContainingIgnoreCase(search.trim());
        }
        if (hasCategory) {
            return productRepository.findByCategoryId(categoryId);
        }
        return productRepository.findAll();
    }
}