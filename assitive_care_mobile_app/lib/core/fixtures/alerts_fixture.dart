class AlertsFixture {
  static List<Map<String, dynamic>> get mockAlerts => [
    {
      'id': '1',
      'title': 'توتر عال - ضوضاء',
      'message': 'ضوضاء 78 dB مع ارتفاع التعرق العصبي GSR. السبب المتوقع: ضوضاء عالية.',
      'time': 'منذ 4 دقائق',
      'type': 'warning',
      'isRead': false,
    },
    {
      'id': '2',
      'title': 'خروج من المنطقة الآمنة',
      'message': 'أحمد خرج من منطقة «المدرسة» الساعة 2:30 م.',
      'time': 'منذ 5 دقائق',
      'type': 'critical',
      'isRead': false,
    },
    {
      'id': '3',
      'title': 'ارتفاع معدل ضربات القلب',
      'message': '115 نبضة/د أثناء الراحة لمدة 10 دقائق.',
      'time': 'منذ 25 دقيقة',
      'type': 'warning',
      'isRead': false,
    },
    {
      'id': '4',
      'title': 'انخفاض الأكسجين',
      'message': 'مستوى الأكسجين انخفض إلى 92%.',
      'time': 'منذ 30 دقيقة',
      'type': 'warning',
      'isRead': true,
    },
    {
      'id': '5',
      'title': 'حركة غير طبيعية',
      'message': 'تم رصد حركة متكررة لمدة 5 دقائق.',
      'time': 'منذ 45 دقيقة',
      'type': 'info',
      'isRead': true,
    },
  ];
}
