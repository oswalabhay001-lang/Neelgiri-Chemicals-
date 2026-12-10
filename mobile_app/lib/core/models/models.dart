// Domain models for the Neelgiri Polyplast ERP & CRM app.
// Kept deliberately simple (plain Dart classes, mutable where a mock
// interaction needs to mutate state) since this layer only backs the UI.

import 'package:flutter/material.dart';

/// ---------------- Roles & users ----------------

enum AppRole {
  superAdmin,
  salesManager,
  salesExecutive,
  warehouseManager,
  warehouseStaff,
  purchaseManager,
  purchaseExecutive,
}

extension AppRoleX on AppRole {
  String get label => switch (this) {
        AppRole.superAdmin => 'Super Admin',
        AppRole.salesManager => 'Sales Manager',
        AppRole.salesExecutive => 'Sales Executive',
        AppRole.warehouseManager => 'Warehouse Manager',
        AppRole.warehouseStaff => 'Warehouse Staff',
        AppRole.purchaseManager => 'Purchase Manager',
        AppRole.purchaseExecutive => 'Purchase Executive',
      };

  String get department => switch (this) {
        AppRole.superAdmin => 'Administration',
        AppRole.salesManager || AppRole.salesExecutive => 'Sales',
        AppRole.warehouseManager || AppRole.warehouseStaff => 'Warehouse',
        AppRole.purchaseManager || AppRole.purchaseExecutive => 'Purchase',
      };

  IconData get icon => switch (this) {
        AppRole.superAdmin => Icons.shield_outlined,
        AppRole.salesManager || AppRole.salesExecutive => Icons.trending_up_rounded,
        AppRole.warehouseManager || AppRole.warehouseStaff => Icons.warehouse_outlined,
        AppRole.purchaseManager || AppRole.purchaseExecutive => Icons.shopping_cart_outlined,
      };

  bool get isSales => this == AppRole.salesManager || this == AppRole.salesExecutive;
  bool get isWarehouse => this == AppRole.warehouseManager || this == AppRole.warehouseStaff;
  bool get isPurchase => this == AppRole.purchaseManager || this == AppRole.purchaseExecutive;
  bool get isManagerTier =>
      this == AppRole.salesManager ||
      this == AppRole.warehouseManager ||
      this == AppRole.purchaseManager ||
      this == AppRole.superAdmin;
}

class AppUser {
  final String id;
  final String name;
  final String employeeId;
  final String mobile;
  final String email;
  final AppRole role;
  final String scope;
  final bool active;

  const AppUser({
    required this.id,
    required this.name,
    required this.employeeId,
    required this.mobile,
    required this.email,
    required this.role,
    required this.scope,
    this.active = true,
  });

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return (parts.first.substring(0, 1) + parts.last.substring(0, 1)).toUpperCase();
  }
}

/// ---------------- CRM ----------------

class FollowUp {
  final String type; // Call, WhatsApp, Email, Meeting, Voice Note
  final String note;
  final String date;
  final String by;

  const FollowUp({required this.type, required this.note, required this.date, required this.by});
}

class Lead {
  final String id;
  final String name;
  final String company;
  final String phone;
  final String email;
  final String requirement;
  final String city;
  final String state;
  final String product;
  final String quantity;
  final String source; // IndiaMART, TradeIndia, Website, Referral, WhatsApp
  final String date;
  String assignedTo;
  String stage; // New, Contacted, Quotation Sent, Negotiation, Won, Lost, Follow-up
  final int aiScore;
  final String value;
  String nextFollowUp;
  final List<FollowUp> history;

  Lead({
    required this.id,
    required this.name,
    required this.company,
    required this.phone,
    required this.email,
    required this.requirement,
    required this.city,
    required this.state,
    required this.product,
    required this.quantity,
    required this.source,
    required this.date,
    required this.assignedTo,
    required this.stage,
    required this.aiScore,
    required this.value,
    required this.nextFollowUp,
    List<FollowUp>? history,
  }) : history = history ?? [];
}

const kLeadStages = [
  'New',
  'Contacted',
  'Quotation Sent',
  'Negotiation',
  'Won',
  'Lost',
  'Follow-up',
];

/// ---------------- Sales / field force ----------------

class ClientVisit {
  final String id;
  final String clientName;
  final String address;
  final String scheduledTime;
  String status; // upcoming, in_progress, done
  String? checkInTime;
  String? checkOutTime;
  final double distanceKm;
  String? remarks;

  ClientVisit({
    required this.id,
    required this.clientName,
    required this.address,
    required this.scheduledTime,
    this.status = 'upcoming',
    this.checkInTime,
    this.checkOutTime,
    this.distanceKm = 0,
    this.remarks,
  });
}

class SalesOrder {
  final String id;
  final String clientName;
  final String company;
  final String product;
  final String grade;
  final String quantity;
  final String priority; // Low, Normal, High, Urgent
  final String salesPerson;
  String warehouse;
  String status;
  final String expectedDelivery;
  final String createdOn;
  String remarks;

  SalesOrder({
    required this.id,
    required this.clientName,
    required this.company,
    required this.product,
    required this.grade,
    required this.quantity,
    required this.priority,
    required this.salesPerson,
    required this.warehouse,
    required this.status,
    required this.expectedDelivery,
    required this.createdOn,
    this.remarks = '',
  });
}

const kOrderStatuses = [
  'Pending',
  'Approved',
  'Warehouse Assigned',
  'Processing',
  'Packing',
  'Ready',
  'Dispatch',
  'Delivered',
  'Completed',
  'Cancelled',
];

/// ---------------- Warehouse / inventory ----------------

class InventoryItem {
  final String code;
  final String material;
  final String grade;
  final String warehouse;
  final double currentQty;
  final double reservedQty;
  final double incomingQty;
  final double minStock;
  final double maxStock;
  final String unit;

  const InventoryItem({
    required this.code,
    required this.material,
    required this.grade,
    required this.warehouse,
    required this.currentQty,
    required this.reservedQty,
    required this.incomingQty,
    required this.minStock,
    required this.maxStock,
    this.unit = 'kg',
  });

  double get availableQty => currentQty - reservedQty;
  bool get isLow => currentQty < minStock;
  bool get isOverstock => currentQty > maxStock * 0.9;
}

/// ---------------- Purchase ----------------

class PurchaseOrder {
  final String id;
  final String vendor;
  final String material;
  final String grade;
  final String quantity;
  final String price;
  final String expectedDelivery;
  final String gst;
  String status;
  String remarks;

  PurchaseOrder({
    required this.id,
    required this.vendor,
    required this.material,
    required this.grade,
    required this.quantity,
    required this.price,
    required this.expectedDelivery,
    required this.gst,
    required this.status,
    this.remarks = '',
  });
}

const kPurchaseStatuses = [
  'Requested',
  'Quotation',
  'Approved',
  'Ordered',
  'Transit',
  'Received',
  'Completed',
  'Cancelled',
];

class NeedToPurchase {
  final String material;
  final String grade;
  final double quantity;
  final String unit;
  final String priority; // Low, Medium, High
  final String reason;

  const NeedToPurchase({
    required this.material,
    required this.grade,
    required this.quantity,
    required this.unit,
    required this.priority,
    required this.reason,
  });
}

class Vendor {
  final String name;
  final String gst;
  final String address;
  final String phone;
  final String email;
  final List<String> products;
  final String paymentTerms;
  final double rating;
  final int onTimePercent;

  const Vendor({
    required this.name,
    required this.gst,
    required this.address,
    required this.phone,
    required this.email,
    required this.products,
    required this.paymentTerms,
    required this.rating,
    required this.onTimePercent,
  });
}

/// ---------------- Notifications ----------------

class AppNotification {
  final String id;
  final String title;
  final String body;
  final String time;
  final String category; // sales, warehouse, purchase, system
  bool read;

  AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.time,
    required this.category,
    this.read = false,
  });
}
