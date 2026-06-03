// lib/core/app_provider.dart
import 'package:flutter/material.dart';
import 'mock_data.dart';

class AppProvider extends ChangeNotifier {
  // نسخ البيانات الافتراضية من الموك داتا لجعلها قابلة للتعديل والـ CRUD
  final List<ServiceItem> _services = List.from(MockData.initialServices);
  final List<RequestItem> _requests = List.from(MockData.initialRequests);
  final List<String> _agencies = List.from(MockData.initialAgencies);
  final List<String> _users = List.from(MockData.initialUsers);

  // Getters لقراءة البيانات من الواجهات
  List<ServiceItem> get services => _services;
  List<RequestItem> get requests => _requests;
  List<String> get agencies => _agencies;
  List<String> get users => _users;

  // --- عمليات إدارة الخدمات ---
  void addService(ServiceItem service) {
    _services.add(service);
    notifyListeners(); // تحديث فوري لكافة الواجهات
  }

  // --- عمليات إدارة الجهات ---
  void addAgency(String name) {
    _agencies.add(name);
    notifyListeners();
  }

  // --- عمليات إدارة المستخدمين ---
  void addUser(String name) {
    _users.add(name);
    notifyListeners();
  }

  // --- عمليات إدارة وتحديث طلبات المعاملات ---
  void addRequest(RequestItem request) {
    _requests.insert(0, request); // إضافة الطلب الجديد في أعلى القائمة
    notifyListeners();
  }

  void updateRequestStatus(String trackingId, String newStatus, Color statusColor) {
    final index = _requests.indexWhere((r) => r.tracking == trackingId);
    if (index != -1) {
      final old = _requests[index];
      _requests[index] = RequestItem(
        old.title,
        old.tracking,
        old.agency,
        newStatus,
        old.date,
        old.icon,
        statusColor,
      );
      notifyListeners();
    }
  }
}