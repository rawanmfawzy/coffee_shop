import 'dart:convert';
import 'package:animate_do/animate_do.dart';
import 'package:coffee_app/core/utils/app_Styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/helper/MyNavigator.dart';
import '../core/utils/app_colors.dart';
import '../core/widgets/cart.dart';
import 'DrinkDetailsPage.dart';
import 'cart_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  List categories = [];
  List drinks = [];
  String searchQuery = "";

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final String response =
    await rootBundle.loadString('assets/data/drinks.json');
    final data = await json.decode(response);
    setState(() {
      categories = data["categories"];
      drinks = data["drinks"];
    });
  }

  @override
  Widget build(BuildContext context) {
    if (categories.isEmpty || drinks.isEmpty) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    String selectedCategory = categories[selectedIndex]["title"];


    final filteredDrinks = drinks.where((drink) {
      final matchesCategory = drink["category"] == selectedCategory;
      final matchesSearch = searchQuery.isEmpty ||
          drink["name"].toString().toLowerCase().contains(searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //  Header with Gradient + Search
          Container(
            width: double.infinity,
            height: 210.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(50.r),
                bottomRight: Radius.circular(50.r),
              ),
              gradient: LinearGradient(
                colors: [AppColors.brown!, AppColors.homecontainer!],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Padding(
              padding: EdgeInsets.only(top: 60.h, left: 20.w, right: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Find the best coffee for you",
                        style: AppStyles.TextStylecaption2,
                      ),
                      Stack(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.shopping_cart_outlined,
                                color: Colors.white),
                            onPressed: () async {
                              await MyNavigator.goTo(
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
                  SizedBox(height: 20.h),
                  Container(
                    padding:
                    EdgeInsets.symmetric(horizontal: 15.w, vertical: 1.h),
                    decoration: BoxDecoration(
                      color: AppColors.caption2,
                      borderRadius: BorderRadius.circular(30.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 6,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.search, color: AppColors.brown),
                        SizedBox(width: 10.w),
                        Expanded(
                          child: TextField(
                            onChanged: (value) {
                              setState(() {
                                searchQuery = value;
                              });
                            },
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: "Search your coffee...",
                              hintStyle: AppStyles.textStylesearchhintText,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: 20.h),

          //  Categories with animation
          SizedBox(
            height: 50.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              itemBuilder: (context, index) {
                bool isSelected = index == selectedIndex;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                    });
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    padding:
                    EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.h),
                    decoration: BoxDecoration(
                      color:
                      isSelected ? AppColors.brown : AppColors.background,
                      borderRadius: BorderRadius.circular(25.r),
                      border: Border.all(
                        color: AppColors.brown!,
                        width: 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        AnimatedScale(
                          scale: isSelected ? 1.2 : 1.0,
                          duration: const Duration(milliseconds: 300),
                          child: SvgPicture.asset(
                            categories[index]["icon"],
                            width: 18.w,
                            height: 18.h,
                            color: isSelected ? Colors.white : AppColors.brown,
                          ),
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          categories[index]["title"],
                          style: GoogleFonts.cairo(
                            color:
                            isSelected ? Colors.white : AppColors.brown,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
              separatorBuilder: (context, index) => SizedBox(width: 12.w),
              itemCount: categories.length,
            ),
          ),

          //  Drinks Grid with animations
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: GridView.builder(
                itemCount: filteredDrinks.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15.w,
                  mainAxisSpacing: 15.h,
                  childAspectRatio: 0.7,
                ),
                itemBuilder: (context, index) {
                  final drink = filteredDrinks[index];
                  return FadeInUp(
                    delay: Duration(milliseconds: 100 * index),
                    child: GestureDetector(
                      onTap: () {
                        MyNavigator.goTo(
                          context,
                           DrinkDetailsPage(drink: drink),
                          type: NavigatorType.push,
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24.r),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 8,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Hero(
                              tag: drink["image"],
                              child: ClipRRect(
                                borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(24.r)),
                                child: Container(
                                  width: double.infinity,
                                  height: 150.h,
                                  decoration: BoxDecoration(
                                    color: Colors.brown.shade50,
                                  ),
                                  child: Image.asset(
                                    drink["image"],
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 5.h),
                            Text(
                              drink["name"],
                              style: GoogleFonts.cairo(
                                fontWeight: FontWeight.bold,
                                fontSize: 16.sp,
                                color: AppColors.brown,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 5.h),
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 10.w, vertical: 4.h),
                              decoration: BoxDecoration(
                                color: AppColors.brown!.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              child: Text(
                                "${drink["price"]} EGP",
                                style: GoogleFonts.cairo(
                                  fontSize: 14.sp,
                                  color: AppColors.brown,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          )
        ],
      ),
    );
  }
}
