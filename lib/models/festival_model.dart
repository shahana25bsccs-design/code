import 'package:flutter/material.dart';

/// Immutable data model representing an Indian festival in THIRUVILA.
class FestivalModel {
  const FestivalModel({
    required this.id,
    required this.name,
    required this.category,
    required this.month,
    required this.shortDescription,
    required this.fullDescription,
    required this.traditions,
    required this.accentColor,
    required this.icon,
  });

  final String id;
  final String name;
  final String category;
  final String month;
  final String shortDescription;
  final String fullDescription;
  final List<String> traditions;
  final Color accentColor;
  final IconData icon;
}
