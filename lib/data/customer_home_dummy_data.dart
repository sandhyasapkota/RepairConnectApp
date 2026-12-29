import 'package:repair_connect/models/customer_home_models.dart';

const Map<String, Object?> _customerHomeResponse = {
  'customer': {
    'id': 'CUS-10028',
    'first_name': 'Aashish',
    'last_name': 'Shrestha',
  },
  'location': {'city': 'Kathmandu', 'country': 'Nepal'},
  'snapshot_at': '2026-10-26T09:41:00+05:45',
  'categories': [
    {'id': 'laptops', 'label': 'Laptops', 'icon_key': 'laptop'},
    {'id': 'phones', 'label': 'Phones', 'icon_key': 'smartphone'},
    {'id': 'appliances', 'label': 'Appliances', 'icon_key': 'refrigerator'},
    {'id': 'electrical', 'label': 'Electrical', 'icon_key': 'electrical'},
  ],
  'active_repair': {
    'id': 'ARC-20348',
    'device_name': 'Dell Inspiron 15',
    'issue': 'Not charging',
    'service': 'Charging port replacement',
    'status': 'In progress',
    'progress': {'current_step': 5, 'total_steps': 6},
    'estimated_completion_at': '2026-10-26T12:00:00+05:45',
    'technician': {
      'id': 'TEC-1047',
      'name': 'Suman Tamang',
      'initials': 'ST',
      'verified': true,
    },
  },
  'quote_summary': {
    'request_id': 'ARC-20351',
    'received_count': 3,
    'device_name': 'Samsung Galaxy A52',
    'issue': 'Cracked screen',
    'technician': {
      'id': 'TEC-1021',
      'name': 'Anita Maharjan',
      'initials': 'AM',
      'verified': true,
      'offer_details': 'Parts + labor',
      'warranty_days': 30,
    },
    'best_value_amount': 2800,
    'currency': 'NPR',
    'additional_quote_count': 2,
    'next_quote_amount': 3100,
  },
};

final CustomerHomeData customerHomeDummyData = CustomerHomeData.fromJson(
  _customerHomeResponse,
);
