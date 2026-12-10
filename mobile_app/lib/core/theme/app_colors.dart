import 'package:flutter/material.dart';

/// Brand palette — deep teal (petrol) primary with an amber accent,
/// echoing the industrial / chemicals identity used across Neelgiri's
/// other internal tools.
class AppColors {
  AppColors._();

  static const petrol = Color(0xFF1F4B4A);
  static const petrolLight = Color(0xFF2E6B67);
  static const ink = Color(0xFF12201F);
  static const steel = Color(0xFF5B6B6C);

  static const amber = Color(0xFFC97A2B);
  static const amberSoft = Color(0xFFF5E4CE);

  static const red = Color(0xFFB3462C);
  static const redSoft = Color(0xFFF6DCD4);

  static const green = Color(0xFF2E6B4F);
  static const greenSoft = Color(0xFFDCEAE0);

  static const blue = Color(0xFF2E5A8C);
  static const blueSoft = Color(0xFFDCE6F2);

  static const bgLight = Color(0xFFF3F5F1);
  static const panelLight = Color(0xFFFFFFFF);
  static const lineLight = Color(0xFFD8DED9);

  static const bgDark = Color(0xFF0E1817);
  static const panelDark = Color(0xFF16211F);
  static const lineDark = Color(0xFF243330);

  /// Consistent color per lead/order/PO stage badge across the app.
  static const Map<String, Color> stageColors = {
    'New': steel,
    'Contacted': blue,
    'Quotation Sent': blue,
    'Negotiation': amber,
    'Won': green,
    'Lost': red,
    'Follow-up': amber,
    'Pending': steel,
    'Approved': blue,
    'Warehouse Assigned': blue,
    'Processing': amber,
    'Waiting Material': red,
    'Packing': amber,
    'Ready': green,
    'Dispatch': amber,
    'Dispatched': amber,
    'Delivered': green,
    'Completed': green,
    'Cancelled': red,
    'Rejected': red,
    'Hold': steel,
    'Requested': steel,
    'Quotation': blue,
    'Ordered': blue,
    'Transit': amber,
    'Received': green,
    'Active': green,
    'Invited': steel,
    'Deactivated': red,
    'Picking': blue,
    'QC': amber,
  };

  static Color stageColor(String stage) => stageColors[stage] ?? steel;
}
