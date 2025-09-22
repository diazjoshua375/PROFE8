import 'package:flutter/material.dart';

class ServiceModel {
  final String id;
  final String name;
  final String description;
  final double price;
  final IconData icon;
  final String category;

  ServiceModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.icon,
    required this.category,
  });

  static List<ServiceModel> getAllServices() {
    return [
      ServiceModel(
        id: '1',
        name: 'Shirt Cleaning',
        description:
            'Professional cleaning and pressing of dress shirts and casual shirts',
        price: 150.00,
        icon: Icons.checkroom,
        category: 'Clothing',
      ),
      ServiceModel(
        id: '2',
        name: 'Suit Cleaning',
        description: 'Complete suit cleaning including jacket and trousers',
        price: 450.00,
        icon: Icons.business_center,
        category: 'Formal Wear',
      ),
      ServiceModel(
        id: '3',
        name: 'Dress Cleaning',
        description: 'Delicate cleaning for dresses and formal wear',
        price: 350.00,
        icon: Icons.woman,
        category: 'Formal Wear',
      ),
      ServiceModel(
        id: '4',
        name: 'Curtain Cleaning',
        description: 'Professional cleaning of curtains and drapes',
        price: 650.00,
        icon: Icons.window,
        category: 'Home Items',
      ),
      ServiceModel(
        id: '5',
        name: 'Blanket Cleaning',
        description: 'Deep cleaning for blankets and comforters',
        price: 400.00,
        icon: Icons.bed,
        category: 'Home Items',
      ),
      ServiceModel(
        id: '6',
        name: 'Leather Cleaning',
        description: 'Specialized cleaning for leather jackets and accessories',
        price: 850.00,
        icon: Icons.style,
        category: 'Specialty',
      ),
    ];
  }

  static List<ServiceModel> getServicesByCategory(String category) {
    return getAllServices()
        .where((service) => service.category == category)
        .toList();
  }
}
