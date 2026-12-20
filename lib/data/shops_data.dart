import 'package:flutter/material.dart';

import '../models/shop.dart';

// ============================================================
//  بيانات محلات حقيقية في الطالبية (بين فيصل والهرم) - الجيزة
//
//  كل محل هنا موجود فعلاً، والاسم والعنوان والتليفون
//  متأخدين من أدلة محلات منشورة على النت، ومكتوب فوق كل
//  مجموعة اسم الدليل اللي جبنا منه البيانات.
//
//  ملاحظتين مهمين بصراحة:
//  1) التقييم (rating) = 0 معناها مفيش تقييم متأكد منه،
//     مش يعني إن المحل وحش. عشان كده شاشة التفاصيل
//     مش بتعرض النجمة لو التقييم صفر.
//  2) المواعيد (hours) فاضية لنفس السبب: مفيش مصدر منشور
//     للمواعيد، فمكتبناش حاجة من عندنا.
//
//  الإحداثيات: مفيش إحداثيات متأكد منها لكل محل، عشان
//  أدلة المحلات بتنشر العنوان والتليفون بس من غير نقطة
//  على الخريطة. عشان كده سايبينها null، والمكان بيتحدد
//  من العنوان المكتوب. لو جبت إحداثيات محل من خرايطة
//  جوجل، حطها في lat و lng.
// ============================================================

// الأقسام اللي بتظهر في الشريط اللي فوق
const List<String> categories = [
  'الكل',
  'جيم',
  'صيدلية',
  'مطعم',
  'كافيه',
  'سوبر ماركت',
  'حلاق',
  'مخبز',
  'موبايلات',
  'ملابس',
  'ميكانيكي',
  'إلكترونيات',
  'أخرى',
];

// قائمة المحلات (كلها في الذاكرة، مفيش إنترنت ولا سيرفر)
const List<Shop> shops = [
  // ---------------- جيم ----------------
  // المصدر: gyms1.com
  Shop(
    name: 'زومبا جيم',
    category: 'جيم',
    address: '١٤٦ ش الشهيد أحمد حمدي، متفرع من ميدان الساعة، الطالبية، فيصل',
    phone: '01110590141',
    hours: '',
    rating: 0,
  ),

  // ---------------- صيدليات ----------------
  // المصدر: egmaps.com (الطالبية) + to-all.com (صيدليات فيصل)
  Shop(
    name: 'صيدلية عبد الكريم',
    category: 'صيدلية',
    address: '٩ ش المدرس، عثمان محرم، الطالبية',
    phone: '01224682608',
    hours: '',
    rating: 0,
  ),
  Shop(
    name: 'صيدليات وائل سمير',
    category: 'صيدلية',
    address: '٣٠٠ ش الهرم، عمارات منتصر، الطالبية، الهرم',
    phone: '01000048472',
    hours: '',
    rating: 0,
  ),
  Shop(
    name: 'صيدليات أسامة وأحمد',
    category: 'صيدلية',
    address: 'ش الطالبية، عند شارع الملك فيصل',
    phone: '0235850505',
    hours: '',
    rating: 0,
  ),
  Shop(
    name: 'صيدلية الأجزاخانة',
    category: 'صيدلية',
    address: '١٩٥ ش فيصل، الطوابق، أمام مطعم الشبراوي',
    phone: '0237806242',
    hours: '',
    rating: 0,
  ),
  Shop(
    name: 'صيدلية سفنكس',
    category: 'صيدلية',
    address: '١٣٣ ش الملك فيصل',
    phone: '0233839402',
    hours: '',
    rating: 0,
  ),

  // ---------------- مطاعم ----------------
  // المصدر: to-all.com (مطاعم فيصل) + egmaps.com (الهرم)
  Shop(
    name: 'مطعم حواوشي شلبي',
    category: 'مطعم',
    address: '١٤٦ ش الملك فيصل، الكوم الأخضر',
    phone: '01014813284',
    hours: '',
    rating: 0,
  ),
  Shop(
    name: 'ابن البلد',
    category: 'مطعم',
    address: '٢ ش الطالبية البحرية، أمام نادي الطالبية، فيصل',
    phone: '0235828107',
    hours: '',
    rating: 0,
  ),
  Shop(
    name: 'مطعم السلطان',
    category: 'مطعم',
    address: '٤٢ ش المنشية، الهرم',
    phone: '01114074180',
    hours: '',
    rating: 0,
  ),
  Shop(
    name: 'مطعم كافيه أفريكانو',
    category: 'مطعم',
    address: '٣٠ ش المطبعة، شارع الملك فيصل',
    phone: '01113830783',
    hours: '',
    rating: 0,
  ),
  Shop(
    name: 'بيتزا فركش',
    category: 'مطعم',
    address: '١ ش الإخلاص، محور المريوطية',
    phone: '01154111916',
    hours: '',
    rating: 0,
  ),

  // ---------------- كافيهات ----------------
  // المصدر: egmaps.com (الطالبية + الهرم)
  Shop(
    name: 'Nubian Cafe & Game',
    category: 'كافيه',
    address: 'ش العروبة الرئيسي، الطالبية، بجوار قهوة الحاج حسن',
    phone: '01156277041',
    hours: '',
    rating: 0,
  ),
  Shop(
    name: 'قهوة الحاج حسن',
    category: 'كافيه',
    address: 'ش العروبة، الطالبية',
    phone: '01124816900',
    hours: '',
    rating: 0,
  ),
  Shop(
    name: 'قهوة الفرسان',
    category: 'كافيه',
    address: 'شارع فيصل',
    phone: '',
    hours: '',
    rating: 0,
  ),
  Shop(
    name: 'الخان كافيه',
    category: 'كافيه',
    address: 'ش كعابيش، الهرم',
    phone: '',
    hours: '',
    rating: 0,
  ),

  // ---------------- سوبر ماركت ----------------
  // المصدر: to-all.com (سوبر ماركت فيصل)
  Shop(
    name: 'سوبر ماركت عباد الرحمن',
    category: 'سوبر ماركت',
    address: '١٨ ش عبد الهادي القوصي، المريوطية، فيصل',
    phone: '01288477708',
    hours: '',
    rating: 0,
  ),
  Shop(
    name: 'بيم ستورز فرع فيصل',
    category: 'سوبر ماركت',
    address: '٥٧/٥٨ ش الصفا والمروة، فيصل',
    phone: '01113800061',
    hours: '',
    rating: 0,
  ),
  Shop(
    name: 'أولاد رجب',
    category: 'سوبر ماركت',
    address: '٩ ش فيصل، بجوار برج الأطباء',
    phone: '19225',
    hours: '',
    rating: 0,
  ),
  Shop(
    name: 'عزب',
    category: 'سوبر ماركت',
    address: '٣٢٨ ش الملك فيصل، كفر طهرمس',
    phone: '01155867888',
    hours: '',
    rating: 0,
  ),

  // ---------------- حلاق ----------------
  // المصدر: egmaps.com
  Shop(
    name: 'صالون كويتي للرجال',
    category: 'حلاق',
    address: 'عارف السمطي، الكنيسة، الطالبية',
    phone: '01112798098',
    hours: '',
    rating: 0,
  ),

  // ---------------- مخبز ----------------
  // المصدر: egmaps.com
  Shop(
    name: 'الشبراوي',
    category: 'مخبز',
    address: 'شارع الهرم',
    phone: '',
    hours: '',
    rating: 0,
  ),

  // ---------------- موبايلات ----------------
  // المصدر: yellowpages.com.eg + دليل شوية + to-all.com (محلات موبايلات فيصل)
  Shop(
    name: 'المصطفى لخدمات المحمول',
    category: 'موبايلات',
    address: '١٦ ش حي الهرم، ميدان الساعة، الطالبية، فيصل',
    phone: '01000611112',
    hours: '',
    rating: 0,
  ),
  Shop(
    name: 'المهندس لخدمات المحمول',
    category: 'موبايلات',
    address: '٧ ش المنشية، الطالبية، فيصل',
    phone: '',
    hours: '',
    rating: 0,
  ),
  Shop(
    name: 'K Mobile',
    category: 'موبايلات',
    address: '٢٤٤ ش الملك فيصل',
    phone: '01151151712',
    hours: '',
    rating: 0,
  ),
  Shop(
    name: 'Dream Mobile Stores',
    category: 'موبايلات',
    address: '١ ش العشرين، فيصل',
    phone: '01033311199',
    hours: '',
    rating: 0,
  ),

  // ---------------- ملابس ----------------
  // المصدر: dalilmadina.com
  Shop(
    name: 'باذ',
    category: 'ملابس',
    address: '٤٠١ ش فيصل، الطالبية',
    phone: '01009404464',
    hours: '',
    rating: 0,
  ),
  Shop(
    name: 'أحذية أمير',
    category: 'ملابس',
    address: '١٠٤ ش المنشية',
    phone: '01281938994',
    hours: '',
    rating: 0,
  ),

  // ---------------- ميكانيكي ----------------
  // المصدر: dalilmadina.com + egmaps.com
  Shop(
    name: 'مايكل لقطع الغيار',
    category: 'ميكانيكي',
    address: '٢٢٩ ش فيصل',
    phone: '01222477138',
    hours: '',
    rating: 0,
  ),
  Shop(
    name: 'معرض أولاد الحاج عرفة السيسي للإطارات والبطاريات',
    category: 'ميكانيكي',
    address: '١٣١ ش العروبة، من عثمان محرم، الطالبية، الهرم',
    phone: '',
    hours: '',
    rating: 0,
  ),
  // ---------------- إلكترونيات / خدمات / أخرى ----------------
  // المصدر: yellowpages.com.eg + دليل شوية (الاسم في الدليل: كونكشن للأقمار الصناعية)
  Shop(
    name: 'كونكشن',
    category: 'إلكترونيات',
    address: '٣٨٩ ش فيصل، الطالبية، بجوار قطاع الكتب',
    phone: '0235822605',
    hours: '',
    rating: 0,
  ),
  // المصدر: eg.shewaya.com
  Shop(
    name: 'بروفيشنال',
    category: 'موبايلات',
    address: '١ ش العطور، فيصل',
    phone: '01224643049',
    hours: '',
    rating: 0,
  ),
  // المصدر: yellowpages.com.eg + دليل شوية
  Shop(
    name: 'الحلبي لقطع غيار السيارات',
    category: 'ميكانيكي',
    address: '٤٠١ ش فيصل، الطالبية',
    phone: '01100901929',
    hours: '',
    rating: 0,
  ),
  // هو اللي قال عليه "العزوز" - الاسم المنشور: عزوز (أقفال).
  // المصدر: eg.shewaya.com
  Shop(
    name: 'عزوز',
    category: 'أخرى',
    address: 'ش المشربية، الطوابق، فيصل',
    phone: '01115827280',
    hours: '',
    rating: 0,
  ),

];

// بترجع الأيقونة اللي تظهر جنب كل قسم
IconData iconForCategory(String category) {
  switch (category) {
    case 'جيم':
      return Icons.fitness_center;
    case 'صيدلية':
      return Icons.local_pharmacy;
    case 'مطعم':
      return Icons.restaurant;
    case 'كافيه':
      return Icons.local_cafe;
    case 'سوبر ماركت':
      return Icons.shopping_cart;
    case 'حلاق':
      return Icons.content_cut;
    case 'مخبز':
      return Icons.bakery_dining;
    case 'موبايلات':
      return Icons.phone_android;
    case 'ملابس':
      return Icons.checkroom;
    case 'ميكانيكي':
      return Icons.car_repair;
    default:
      return Icons.store;
  }
}
