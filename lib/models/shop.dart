// الكلاس ده بيمثل محل واحد.
// كل محل ليه اسم وقسم وعنوان وتليفون ومواعيد وتقييم،
// وكمان مكانه على الخريطة (خط العرض وخط الطول) لو معانا.
class Shop {
  final String name;
  final String category;
  final String address;
  final String phone;
  final String hours;
  final double rating;

  // إحداثيات المحل. ممكن تكون null لو مش عارفين مكانه بالظبط،
  // وساعتها بنعتمد على العنوان المكتوب بس.
  final double? lat;
  final double? lng;

  const Shop({
    required this.name,
    required this.category,
    required this.address,
    required this.phone,
    required this.hours,
    required this.rating,
    this.lat,
    this.lng,
  });
}
