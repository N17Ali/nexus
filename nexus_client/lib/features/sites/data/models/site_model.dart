import 'package:nexus/features/sites/domain/entities/site.dart';

class SiteModel extends Site {
  const SiteModel({required super.id, required super.name});

  factory SiteModel.fromJson(Map<String, dynamic> json) {
    return SiteModel(id: json['id'], name: json['name']);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}
