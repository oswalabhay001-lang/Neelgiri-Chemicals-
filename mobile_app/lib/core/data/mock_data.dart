import '../models/models.dart';

/// Static, in-memory sample data so every screen renders real-looking
/// content without a backend. Lists are mutable (non-const) because a
/// few screens (status updates, new lead, check-in) mutate them in place
/// to simulate a working flow.
class MockData {
  MockData._();

  static const warehouses = ['Mumbai WH-1 (Bhiwandi)', 'Vapi WH-2', 'Chennai WH-3'];

  static final currentUser = const AppUser(
    id: 'U-104',
    name: 'Rohit Deshmukh',
    employeeId: 'NGP-0104',
    mobile: '+91 98200 11234',
    email: 'rohit.deshmukh@neelgiripolyplast.com',
    role: AppRole.salesExecutive,
    scope: 'Mumbai Territory',
  );

  static final users = <AppUser>[
    const AppUser(
      id: 'U-100',
      name: 'Vikram Shah',
      employeeId: 'NGP-0001',
      mobile: '+91 98200 00001',
      email: 'vikram.shah@neelgiripolyplast.com',
      role: AppRole.superAdmin,
      scope: 'All Departments',
    ),
    const AppUser(
      id: 'U-101',
      name: 'Anjali Nair',
      employeeId: 'NGP-0021',
      mobile: '+91 98200 00021',
      email: 'anjali.nair@neelgiripolyplast.com',
      role: AppRole.salesManager,
      scope: 'West Region',
    ),
    const AppUser(
      id: 'U-104',
      name: 'Rohit Deshmukh',
      employeeId: 'NGP-0104',
      mobile: '+91 98200 11234',
      email: 'rohit.deshmukh@neelgiripolyplast.com',
      role: AppRole.salesExecutive,
      scope: 'Mumbai Territory',
    ),
    const AppUser(
      id: 'U-105',
      name: 'Priya Iyer',
      employeeId: 'NGP-0105',
      mobile: '+91 98200 11235',
      email: 'priya.iyer@neelgiripolyplast.com',
      role: AppRole.salesExecutive,
      scope: 'Pune Territory',
    ),
    const AppUser(
      id: 'U-110',
      name: 'Suresh Patil',
      employeeId: 'NGP-0210',
      mobile: '+91 98200 22010',
      email: 'suresh.patil@neelgiripolyplast.com',
      role: AppRole.warehouseManager,
      scope: 'Mumbai WH-1',
    ),
    const AppUser(
      id: 'U-111',
      name: 'Fathima K.',
      employeeId: 'NGP-0211',
      mobile: '+91 98200 22011',
      email: 'fathima.k@neelgiripolyplast.com',
      role: AppRole.warehouseStaff,
      scope: 'Mumbai WH-1',
      active: false,
    ),
    const AppUser(
      id: 'U-120',
      name: 'Manish Gupta',
      employeeId: 'NGP-0310',
      mobile: '+91 98200 33010',
      email: 'manish.gupta@neelgiripolyplast.com',
      role: AppRole.purchaseManager,
      scope: 'HQ Purchase',
    ),
    const AppUser(
      id: 'U-121',
      name: 'Divya Menon',
      employeeId: 'NGP-0311',
      mobile: '+91 98200 33011',
      email: 'divya.menon@neelgiripolyplast.com',
      role: AppRole.purchaseExecutive,
      scope: 'HQ Purchase',
    ),
  ];

  static final leads = <Lead>[
    Lead(
      id: 'L-2201',
      name: 'Suresh Rao',
      company: 'Suvarna Polymers Pvt Ltd',
      phone: '+91 90220 11223',
      email: 'suresh@suvarnapolymers.in',
      requirement: 'Monthly supply of PP Copolymer granules',
      city: 'Bhiwandi',
      state: 'Maharashtra',
      product: 'PP Copolymer',
      quantity: '2,000 kg/month',
      source: 'IndiaMART',
      date: '12 Dec 2026',
      assignedTo: 'Rohit Deshmukh',
      stage: 'Quotation Sent',
      aiScore: 82,
      value: '₹4.2L',
      nextFollowUp: 'Today, 4:00 PM',
      history: [
        const FollowUp(type: 'Call', note: 'Discussed pricing for Q1 order.', date: '12 Dec 2026', by: 'Rohit Deshmukh'),
        const FollowUp(type: 'Email', note: 'Sent quotation #Q-1187, 30-day credit.', date: '14 Dec 2026', by: 'Rohit Deshmukh'),
      ],
    ),
    Lead(
      id: 'L-2202',
      name: 'Kesari Shah',
      company: 'Kesari Coatings',
      phone: '+91 90220 11224',
      email: 'kesari@kesaricoatings.in',
      requirement: 'Calcium Carbonate for paint base',
      city: 'Navi Mumbai',
      state: 'Maharashtra',
      product: 'Calcium Carbonate Fine',
      quantity: '900 kg',
      source: 'Website',
      date: '2 Dec 2026',
      assignedTo: 'Anjali Nair',
      stage: 'New',
      aiScore: 65,
      value: '₹1.1L',
      nextFollowUp: 'Tomorrow, 11:00 AM',
    ),
    Lead(
      id: 'L-2203',
      name: 'Omkar Shetty',
      company: 'Om Shree Resins',
      phone: '+91 90220 11225',
      email: 'omkar@omshreeresins.in',
      requirement: 'Bentonite powder for drilling fluid additive',
      city: 'Vapi',
      state: 'Gujarat',
      product: 'Bentonite N-200',
      quantity: '1,100 kg',
      source: 'WhatsApp',
      date: '28 Nov 2026',
      assignedTo: 'Rohit Deshmukh',
      stage: 'Negotiation',
      aiScore: 91,
      value: '₹6.8L',
      nextFollowUp: 'Today, 6:30 PM',
      history: [
        const FollowUp(type: 'Meeting', note: 'Sample approved, discussing bulk rate.', date: '5 Dec 2026', by: 'Rohit Deshmukh'),
      ],
    ),
    Lead(
      id: 'L-2204',
      name: 'Vindhya Menon',
      company: 'Vindhya Additives Co.',
      phone: '+91 90220 11226',
      email: 'vindhya@vindhyaadditives.in',
      requirement: 'Silica for rubber compounding',
      city: 'Ankleshwar',
      state: 'Gujarat',
      product: 'Silica A-400',
      quantity: '700 kg',
      source: 'TradeIndia',
      date: '20 Nov 2026',
      assignedTo: 'Priya Iyer',
      stage: 'Follow-up',
      aiScore: 47,
      value: '₹2.4L',
      nextFollowUp: 'Overdue — 3 days',
    ),
    Lead(
      id: 'L-2205',
      name: 'Trident Procurement',
      company: 'Trident Pigments',
      phone: '+91 90220 11227',
      email: 'procurement@tridentpigments.in',
      requirement: 'Titanium Dioxide for master-batch production',
      city: 'Ankleshwar',
      state: 'Gujarat',
      product: 'Titanium Dioxide R-902',
      quantity: '2,000 kg',
      source: 'IndiaMART',
      date: '14 Nov 2026',
      assignedTo: 'Anjali Nair',
      stage: 'Won',
      aiScore: 74,
      value: '₹9.0L',
      nextFollowUp: '—',
    ),
    Lead(
      id: 'L-2206',
      name: 'Nakoda Buyer',
      company: 'Nakoda Industries',
      phone: '+91 90220 11228',
      email: 'buyer@nakodaind.in',
      requirement: 'Talc Micro for PVC compounding',
      city: 'Chennai',
      state: 'Tamil Nadu',
      product: 'Talc Micro-60',
      quantity: '350 kg',
      source: 'TradeIndia',
      date: '8 Nov 2026',
      assignedTo: 'Priya Iyer',
      stage: 'Lost',
      aiScore: 38,
      value: '₹0.8L',
      nextFollowUp: '—',
    ),
  ];

  static final visits = <ClientVisit>[
    ClientVisit(id: 'V-1', clientName: 'Suvarna Polymers Pvt Ltd', address: 'MIDC Phase 2, Bhiwandi', scheduledTime: '09:30 AM', distanceKm: 18.4),
    ClientVisit(id: 'V-2', clientName: 'Kesari Coatings', address: 'Turbhe Industrial Estate, Navi Mumbai', scheduledTime: '11:15 AM', distanceKm: 9.1),
    ClientVisit(id: 'V-3', clientName: 'Om Shree Resins', address: 'Vapi GIDC, Gujarat', scheduledTime: '01:00 PM', distanceKm: 182.0),
    ClientVisit(
      id: 'V-4',
      clientName: 'Trident Pigments',
      address: 'Ankleshwar Industrial Area',
      scheduledTime: '08:00 AM',
      status: 'done',
      checkInTime: '08:02 AM',
      checkOutTime: '08:46 AM',
      distanceKm: 221.0,
      remarks: 'Discussed Q1 rate contract. Positive.',
    ),
  ];

  static final salesOrders = <SalesOrder>[
    SalesOrder(id: 'SO-5510', clientName: 'Suvarna Polymers', company: 'Suvarna Polymers Pvt Ltd', product: 'PP Copolymer', grade: 'Injection Grade', quantity: '2,000 kg', priority: 'High', salesPerson: 'Rohit Deshmukh', warehouse: 'Mumbai WH-1 (Bhiwandi)', status: 'Processing', expectedDelivery: '18 Dec 2026', createdOn: '12 Dec 2026'),
    SalesOrder(id: 'SO-5511', clientName: 'Anmol Fillers', company: 'Anmol Fillers Pvt Ltd', product: 'Bentonite N-200', grade: 'N-200', quantity: '1,200 kg', priority: 'Normal', salesPerson: 'Rohit Deshmukh', warehouse: 'Mumbai WH-1 (Bhiwandi)', status: 'Packing', expectedDelivery: '16 Dec 2026', createdOn: '10 Dec 2026'),
    SalesOrder(id: 'SO-5512', clientName: 'Deccan Resins', company: 'Deccan Resins Pvt Ltd', product: 'Titanium Dioxide', grade: 'R-902', quantity: '600 kg', priority: 'Normal', salesPerson: 'Anjali Nair', warehouse: 'Mumbai WH-1 (Bhiwandi)', status: 'Pending', expectedDelivery: '20 Dec 2026', createdOn: '9 Dec 2026'),
    SalesOrder(id: 'SO-5513', clientName: 'Coastal Chem', company: 'Coastal Chem Industries', product: 'Bentonite N-200', grade: 'N-200', quantity: '3,000 kg', priority: 'Urgent', salesPerson: 'Priya Iyer', warehouse: 'Mumbai WH-1 (Bhiwandi)', status: 'Approved', expectedDelivery: '14 Dec 2026', createdOn: '9 Dec 2026'),
    SalesOrder(id: 'SO-5520', clientName: 'Kesari Coatings', company: 'Kesari Coatings', product: 'Calcium Carbonate', grade: 'Fine', quantity: '900 kg', priority: 'Normal', salesPerson: 'Anjali Nair', warehouse: 'Vapi WH-2', status: 'Ready', expectedDelivery: '13 Dec 2026', createdOn: '6 Dec 2026'),
    SalesOrder(id: 'SO-5521', clientName: 'Trident Pigments', company: 'Trident Pigments', product: 'Kaolin', grade: 'Q-1', quantity: '2,400 kg', priority: 'High', salesPerson: 'Priya Iyer', warehouse: 'Vapi WH-2', status: 'Dispatch', expectedDelivery: '12 Dec 2026', createdOn: '2 Dec 2026'),
    SalesOrder(id: 'SO-5530', clientName: 'Vindhya Additives', company: 'Vindhya Additives Co.', product: 'Silica', grade: 'A-400', quantity: '700 kg', priority: 'Normal', salesPerson: 'Priya Iyer', warehouse: 'Chennai WH-3', status: 'Delivered', expectedDelivery: '5 Dec 2026', createdOn: '29 Nov 2026'),
  ];

  static final inventory = <InventoryItem>[
    const InventoryItem(code: 'TIO2-R902', material: 'Titanium Dioxide', grade: 'R-902', warehouse: 'Mumbai WH-1 (Bhiwandi)', currentQty: 4200, reservedQty: 900, incomingQty: 600, minStock: 2000, maxStock: 8000),
    const InventoryItem(code: 'CACO3-F1', material: 'Calcium Carbonate', grade: 'Fine', warehouse: 'Vapi WH-2', currentQty: 850, reservedQty: 400, incomingQty: 0, minStock: 1000, maxStock: 5000),
    const InventoryItem(code: 'BENT-N200', material: 'Bentonite', grade: 'N-200', warehouse: 'Mumbai WH-1 (Bhiwandi)', currentQty: 6100, reservedQty: 1200, incomingQty: 300, minStock: 3000, maxStock: 9000),
    const InventoryItem(code: 'SIL-A400', material: 'Silica', grade: 'A-400', warehouse: 'Chennai WH-3', currentQty: 1250, reservedQty: 600, incomingQty: 0, minStock: 1500, maxStock: 6000),
    const InventoryItem(code: 'KAOL-Q1', material: 'Kaolin', grade: 'Q-1', warehouse: 'Vapi WH-2', currentQty: 3050, reservedQty: 500, incomingQty: 800, minStock: 2000, maxStock: 7000),
    const InventoryItem(code: 'TALC-M60', material: 'Talc', grade: 'Micro-60', warehouse: 'Chennai WH-3', currentQty: 410, reservedQty: 150, incomingQty: 0, minStock: 800, maxStock: 4000),
    const InventoryItem(code: 'PP-COPOLY', material: 'PP Copolymer', grade: 'Injection', warehouse: 'Mumbai WH-1 (Bhiwandi)', currentQty: 7600, reservedQty: 2000, incomingQty: 0, minStock: 3000, maxStock: 9000),
  ];

  static List<InventoryItem> get lowStockItems => inventory.where((i) => i.isLow).toList();

  static final purchaseOrders = <PurchaseOrder>[
    PurchaseOrder(id: 'PO-7701', vendor: 'Ashoka Minerals', material: 'Bentonite', grade: 'N-200', quantity: '5,000 kg', price: '₹38/kg', expectedDelivery: '18 Dec 2026', gst: '27AABCA1234C1Z5', status: 'Ordered'),
    PurchaseOrder(id: 'PO-7702', vendor: 'Global Pigment Traders', material: 'Titanium Dioxide', grade: 'R-902', quantity: '3,000 kg', price: '₹212/kg', expectedDelivery: '22 Dec 2026', gst: '24AAGPT5678D1Z2', status: 'Transit'),
    PurchaseOrder(id: 'PO-7703', vendor: 'Konkan Chemicals', material: 'Calcium Carbonate', grade: 'Fine', quantity: '2,500 kg', price: '₹14/kg', expectedDelivery: '15 Dec 2026', gst: '27AAKCC9012E1Z8', status: 'Quotation'),
    PurchaseOrder(id: 'PO-7704', vendor: 'Ashoka Minerals', material: 'Silica', grade: 'A-400', quantity: '1,800 kg', price: '₹56/kg', expectedDelivery: '11 Dec 2026', gst: '27AABCA1234C1Z5', status: 'Received'),
    PurchaseOrder(id: 'PO-7705', vendor: 'Global Pigment Traders', material: 'Kaolin', grade: 'Q-1', quantity: '4,000 kg', price: '₹21/kg', expectedDelivery: '28 Dec 2026', gst: '24AAGPT5678D1Z2', status: 'Requested'),
  ];

  static const needToPurchase = <NeedToPurchase>[
    NeedToPurchase(material: 'Calcium Carbonate', grade: 'Fine', quantity: 2500, unit: 'kg', priority: 'High', reason: 'Stock below reorder level'),
    NeedToPurchase(material: 'Talc', grade: 'Micro-60', quantity: 1800, unit: 'kg', priority: 'High', reason: 'Stock below reorder level'),
    NeedToPurchase(material: 'Silica', grade: 'A-400', quantity: 2000, unit: 'kg', priority: 'Medium', reason: 'Order SO-5530 reserved more than available'),
  ];

  static const vendors = <Vendor>[
    Vendor(name: 'Ashoka Minerals', gst: '27AABCA1234C1Z5', address: 'MIDC Taloja, Navi Mumbai', phone: '+91 98220 44501', email: 'sales@ashokaminerals.in', products: ['Bentonite', 'Silica'], paymentTerms: '45 days credit', rating: 4.6, onTimePercent: 94),
    Vendor(name: 'Global Pigment Traders', gst: '24AAGPT5678D1Z2', address: 'Vatva GIDC, Ahmedabad', phone: '+91 98220 44502', email: 'orders@globalpigment.in', products: ['Titanium Dioxide', 'Kaolin'], paymentTerms: '30 days credit', rating: 3.8, onTimePercent: 81),
    Vendor(name: 'Konkan Chemicals', gst: '27AAKCC9012E1Z8', address: 'Ratnagiri Industrial Area', phone: '+91 98220 44503', email: 'info@konkanchem.in', products: ['Calcium Carbonate', 'Talc'], paymentTerms: '15 days credit', rating: 4.9, onTimePercent: 98),
  ];

  static final notifications = <AppNotification>[
    AppNotification(id: 'N1', title: 'New lead assigned', body: 'Suvarna Polymers Pvt Ltd — PP Copolymer inquiry via IndiaMART.', time: '10 min ago', category: 'sales'),
    AppNotification(id: 'N2', title: 'Order approved', body: 'SO-5513 for Coastal Chem has been approved and needs warehouse assignment.', time: '42 min ago', category: 'sales'),
    AppNotification(id: 'N3', title: 'Urgent order received', body: 'SO-5513 marked Urgent priority — Coastal Chem, 3,000 kg Bentonite.', time: '1 hr ago', category: 'warehouse'),
    AppNotification(id: 'N4', title: 'Low stock alert', body: 'Calcium Carbonate Fine is below reorder level at Vapi WH-2.', time: '2 hr ago', category: 'purchase'),
    AppNotification(id: 'N5', title: 'Vendor delay', body: 'Global Pigment Traders — PO-7702 delivery pushed by 3 days.', time: '5 hr ago', category: 'purchase', read: true),
    AppNotification(id: 'N6', title: 'Dispatch reminder', body: 'SO-5521 for Trident Pigments is ready — dispatch before 5 PM.', time: 'Yesterday', category: 'warehouse', read: true),
    AppNotification(id: 'N7', title: 'Visit reminder', body: 'Om Shree Resins visit scheduled at 1:00 PM today.', time: 'Yesterday', category: 'sales', read: true),
  ];
}
