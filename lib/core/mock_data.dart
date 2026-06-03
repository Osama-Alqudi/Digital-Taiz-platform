// lib/core/mock_data.dart
import 'package:flutter/material.dart';
import 'app_theme.dart';

class ServiceItem {
  final String title;
  final String subtitle;
  final String agency;
  final IconData icon;
  final Color color;

  ServiceItem(this.title, this.subtitle, this.agency, this.icon, this.color);
}

class RequestItem {
  final String title;
  final String tracking;
  final String agency;
  final String status;
  final String date;
  final IconData icon;
  final Color color;

  RequestItem(this.title, this.tracking, this.agency, this.status, this.date, this.icon, this.color);
}

class NotificationItem {
  final String title;
  final String body;
  final String time;
  final IconData icon;
  final Color color;

  NotificationItem(this.title, this.body, this.time, this.icon, this.color, {required bool isRead});
}

class MockData {
  // الجهات المبدئية
  static final List<String> initialAgencies = [
    'الأحوال المدنية',
    'الرعاية الاجتماعية',
    'خدمة الجمهور',
    'مكتب الصحة',
    'صندوق النظافة والتحسين'
  ];

  // المستخدمين المبدئيين
  static final List<String> initialUsers = [
    'مواطن تجريبي محترف',
    'المهندس أحمد المعمري (موظف)',
    'الأستاذة أروى القدسي (مدير نظام)',
    'محمد نايف الشميري (مواطن)'
  ];

  // الخدمات المبدئية
  static final List<ServiceItem> initialServices = [
    ServiceItem('طلب مراجعة بيانات', 'الأحوال المدنية • تعديل وتصحيح وثائق شخصية', 'الأحوال المدنية', Icons.assignment_ind_rounded, AppColors.primary),
    ServiceItem('تجديد بطاقة شخصية', 'الأحوال المدنية • تجديد الهوية الوطنية المنتهية', 'الأحوال المدنية', Icons.badge_rounded, AppColors.accent),
    ServiceItem('كرت الرعاية الاجتماعية', 'الرعاية الاجتماعية • إصدار بطاقة الدعم الشهري', 'الرعاية الاجتماعية', Icons.volunteer_activism_rounded, AppColors.purple),
    ServiceItem('بلاغ عن تراكم مخلفات', 'النظافة والتحسين • إرسال موقع لفرق الاستجابة', 'صندوق النظافة والتحسين', Icons.delete_sweep_rounded, AppColors.warning),
  ];

  // الطلبات الافتراضية
  static final List<RequestItem> initialRequests = [
    RequestItem('طلب مراجعة بيانات', 'TDG-2026-000125', 'الأحوال المدنية', 'قيد المراجعة', '13 مايو 2026', Icons.description_rounded, AppColors.primary),
    RequestItem('تجديد بطاقة شخصية', 'TDG-2026-000110', 'الأحوال المدنية', 'مكتمل', '10 مايو 2026', Icons.badge_rounded, AppColors.success),
    RequestItem('بلاغ تراكم مخلفات', 'TDG-2026-000098', 'صندوق النظافة', 'تم الرد', '08 مايو 2026', Icons.warning_rounded, AppColors.accent),
  ];

  // الإشعارات
  static final List<NotificationItem> notifications = [
    NotificationItem('تحديث حالة المعاملة', 'تمت الموافقة المبدئية على طلب تجديد بطاقتك الشخصية.', 'منذ دقيقتين', Icons.check_circle_rounded, AppColors.success, isRead:true),
    NotificationItem('بلاغ مستلم', 'تم توجيه فريق النظافة إلى الموقع المحدد في بلاغك بنجاح.', 'منذ ساعة', Icons.info_rounded, AppColors.accent, isRead:true),
  ];

  static Iterable<dynamic>? get services => null;

  static Iterable<dynamic>? get requests => null;
}