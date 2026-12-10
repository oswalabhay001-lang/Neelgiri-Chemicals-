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
  final String remarks;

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
