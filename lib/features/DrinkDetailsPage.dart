import 'package:coffee_app/core/utils/app_Styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/helper/MyNavigator.dart';
import '../core/utils/app_colors.dart';
import '../core/widgets/cart.dart';
import 'cart_screen.dart';

class DrinkDetailsPage extends StatefulWidget {
  final Map<String, dynamic> drink;
  const DrinkDetailsPage({super.key, required this.drink});

  @override
  State<DrinkDetailsPage> createState() => _DrinkDetailsPageState();
}

class _DrinkDetailsPageState extends State<DrinkDetailsPage>
    with SingleTickerProviderStateMixin {
  int quantity = 1;
  int selectedSize = 0; // 0 = Small, 1 = Medium, 2 = Large
  int sugar = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.detailsbackground,
      appBar: AppBar(
        backgroundColor: AppColors.brown,
        elevation: 0,
        title: Text(
          widget.drink["name"],
          style: AppStyles.textStylenamedetails,
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart_outlined),
                onPressed: () {
                  MyNavigator.goTo(
                    context,
                    const CartScreen(),
                    type: NavigatorType.push,
                  );
                  setState(() {});
                },
              ),
              if (cartItems.isNotEmpty)
                Positioned(
                  right: 2,
                  top: 0,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 18,
                      minHeight: 18,
                    ),
                    child: Text(
                      '${cartItems.length}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Hero(
            tag: widget.drink["image"],
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20.r),
                bottomRight: Radius.circular(20.r),
              ),
              child: Image.asset(
                widget.drink["image"],
                height: 220.h,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(height: 20.h),

          /// الاسم + الكمية
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.drink["name"],
                  style: AppStyles.textStylenamedetails2,
                ),
                Row(
                  children: [
                    _roundBtn(Icons.remove, () {
                      if (quantity > 1) setState(() => quantity--);
                    }),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12.w),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 250),
                        child: Text(
                          "$quantity",
                          key: ValueKey(quantity),
                          style: AppStyles.textStylenamedetails,
                        ),
                      ),
                    ),
                    _roundBtn(Icons.add, () {
                      setState(() => quantity++);
                    }),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 8.h),

          /// التقييم
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Row(
              children: [
                Icon(Icons.star, color: AppColors.stars, size: 20.w),
                Icon(Icons.star, color: AppColors.stars, size: 20.w),
                Icon(Icons.star, color: AppColors.stars, size: 20.w),
                Icon(Icons.star, color:AppColors.stars, size: 20.w),
                Icon(Icons.star_half, color: AppColors.stars, size: 20.w),
                SizedBox(width: 8.w),
                Text(
                  "4.5 (120 reviews)",
                  style: GoogleFonts.cairo(
                    fontSize: 14.sp,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20.h),

          /// باقي المكونات (الحجم + السكر)
          Expanded(
            child: Container(
              padding: EdgeInsets.all(20.w),
              margin: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// اختيار الحجم
                  Text("Size",
                      style: GoogleFonts.cairo(
                          fontSize: 20.sp, fontWeight: FontWeight.w600)),
                  SizedBox(height: 12.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List.generate(3, (index) {
                      final sizes = ["Small", "Medium", "Large"];
                      final icons = [
                        Icons.coffee_outlined,
                        Icons.coffee,
                        Icons.local_cafe,
                      ];
                      return GestureDetector(
                        onTap: () => setState(() => selectedSize = index),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          padding: EdgeInsets.symmetric(
                              horizontal: 12.w, vertical: 6.h),
                          decoration: BoxDecoration(
                            color: selectedSize == index
                                ? AppColors.brown!.withOpacity(0.1)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                icons[index],
                                size: 26.w,
                                color: selectedSize == index
                                    ? AppColors.brown
                                    : Colors.grey,
                              ),
                              SizedBox(width: 6.w),
                              Text(
                                sizes[index],
                                style: GoogleFonts.cairo(
                                  color: selectedSize == index
                                      ? AppColors.brown
                                      : Colors.grey,
                                  fontWeight: selectedSize == index
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                ),
                              )
                            ],
                          ),
                        ),
                      );
                    }),
                  ),
                  SizedBox(height: 25.h),

                  /// السكر
                  Text("Sugar",
                      style: GoogleFonts.cairo(
                          fontSize: 20.sp, fontWeight: FontWeight.w600)),
                  SizedBox(height: 12.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List.generate(4, (index) {
                      final icons = [
                        Icons.close,
                        Icons.looks_one,
                        Icons.looks_two,
                        Icons.looks_3
                      ];
                      return GestureDetector(
                        onTap: () => setState(() => sugar = index),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          padding: EdgeInsets.symmetric(
                              horizontal: 10.w, vertical: 6.h),
                          decoration: BoxDecoration(
                            color: sugar == index
                                ? AppColors.brown!.withOpacity(0.1)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                icons[index],
                                size: 24.w,
                                color: sugar == index
                                    ? AppColors.brown
                                    : Colors.grey,
                              ),
                              SizedBox(width: 5.w),
                              Text(
                                index == 0 ? "Without" : "$index",
                                style: GoogleFonts.cairo(
                                  color: sugar == index
                                      ? AppColors.brown
                                      : Colors.grey,
                                  fontWeight: sugar == index
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),
          ),

          /// زرار Add to Cart مع الحساب الجديد
          Container(
            margin: EdgeInsets.all(16.w),
            width: double.infinity,
            height: 55.h,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30.r)),
              ),
              onPressed: () {
                int basePrice = widget.drink["price"];
                int extra = 0;
                if (selectedSize == 1) extra = 5;
                if (selectedSize == 2) extra = 10;

                cartItems.add(CartItem(
                  name: widget.drink["name"],
                  image: widget.drink["image"],
                  price: basePrice + extra,
                  size: selectedSize,
                  sugar: sugar,
                  quantity: quantity,
                ));

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                      content: Text("${widget.drink["name"]} added to cart",
                        style: TextStyle(
                          color: AppColors.brown,
                        ),),
                    backgroundColor:AppColors.beige ,

                  ),
                );
              },
              child: Ink(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.brown!, Colors.black87],
                  ),
                  borderRadius: BorderRadius.circular(30.r),
                ),
                child: Center(
                  child: Builder(
                    builder: (context) {
                      int basePrice = widget.drink["price"];
                      int extra = 0;
                      if (selectedSize == 1) extra = 5; // Medium
                      if (selectedSize == 2) extra = 10; // Large
                      int totalPrice = (basePrice + extra) * quantity;
                      return Text(
                        "Add to Cart - $totalPrice EGP",
                        style: GoogleFonts.cairo(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _roundBtn(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(30.r),
      child: Container(
        width: 38.w,
        height: 38.h,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.brown!.withOpacity(0.1),
        ),
        child: Icon(icon, color: AppColors.brown, size: 20.sp),
      ),
    );
  }
}
