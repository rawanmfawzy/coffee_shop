import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/helper/MyNavigator.dart';
import '../core/utils/app_colors.dart';
import '../core/widgets/cart.dart';
import 'checkout_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  String _sizeName(int size) {
    if (size == 0) return "Small";
    if (size == 1) return "Medium";
    return "Large";
  }

  @override
  Widget build(BuildContext context) {
    int total =
    cartItems.fold(0, (sum, item) => sum + (item.price * item.quantity));

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "My Cart",
          style: GoogleFonts.cairo(fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppColors.brown,
      ),
      body: cartItems.isEmpty
          ? Center(
        child: Text(
          "Cart is empty",
          style: GoogleFonts.cairo(fontSize: 18.sp),
        ),
      )
          : Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                final item = cartItems[index];
                return Card(
                  margin: EdgeInsets.all(10.w),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: ListTile(
                    leading: Image.asset(
                      item.image,
                      width: 50.w,
                      fit: BoxFit.cover,
                    ),
                    title: Text(
                      item.name,
                      style: GoogleFonts.cairo(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      "${_sizeName(item.size)} • Sugar: ${item.sugar} • Qty: ${item.quantity}",
                      style: GoogleFonts.cairo(fontSize: 13.sp),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "${item.price * item.quantity} EGP",
                          style: GoogleFonts.cairo(
                            fontWeight: FontWeight.bold,
                            color: AppColors.brown,
                          ),
                        ),
                        SizedBox(width: 5.w),
                        IconButton(
                          icon:
                          const Icon(Icons.delete, color: Colors.grey),
                          onPressed: () {
                            setState(() {
                              cartItems.removeAt(index);
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // 🔹 الإجمالي + زرار الدفع
          Container(
            padding:
            EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                  offset: const Offset(0, -2),
                )
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Total: $total EGP",
                  style: GoogleFonts.cairo(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.brown,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                  ),
                  onPressed: () {
                    MyNavigator.goTo(
                      context,
                      CheckoutScreen(subtotal: total.toDouble()),
                      type: NavigatorType.push,
                    ).then((_) {
                      setState(() {
                        cartItems.clear();
                      });
                    });
                  },
                  child: Text(
                    "Checkout",
                    style: GoogleFonts.cairo(color: Colors.white),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
