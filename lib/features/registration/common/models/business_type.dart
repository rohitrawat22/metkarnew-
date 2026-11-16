import 'package:flutter/material.dart';

enum BusinessType {
  shopkeeper,
  restaurant,
  mechanic,
  scrapVendor,
}

class BusinessTypeModel {
  final BusinessType type;
  final String title;
  final String description;
  final IconData icon;

  const BusinessTypeModel({
    required this.type,
    required this.title,
    required this.description,
    required this.icon,
  });

  static const List<BusinessTypeModel> allTypes = [
    BusinessTypeModel(
      type: BusinessType.shopkeeper,
      title: 'Shopkeeper',
      description: 'Retail stores, grocers, and local markets selling everyday goods.',
      icon: Icons.store_rounded,
    ),
    BusinessTypeModel(
      type: BusinessType.restaurant,
      title: 'Restaurant',
      description: 'Eateries, cafes, and food vendors offering prepared meals.',
      icon: Icons.restaurant_rounded,
    ),
    BusinessTypeModel(
      type: BusinessType.mechanic,
      title: 'Mechanic',
      description: 'Auto repair shops, service centers, and specialized technicians.',
      icon: Icons.build_rounded,
    ),
    BusinessTypeModel(
      type: BusinessType.scrapVendor,
      title: 'Scrap Vendor',
      description: 'Recycling centers and bulk collectors of reusable materials.',
      icon: Icons.recycling_rounded,
    ),
  ];
}
