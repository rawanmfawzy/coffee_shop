import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/helper/MyNavigator.dart';
import '../core/utils/app_colors.dart';
import '../core/utils/app_Styles.dart';
import 'order_success_screen.dart';

class CheckoutScreen extends StatefulWidget {
  final double subtotal;

  const CheckoutScreen({
    super.key,
    required this.subtotal,
  });

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController addressController = TextEditingController();

  final TextEditingController cardNumberController = TextEditingController();
  final TextEditingController expiryDateController = TextEditingController();
  final TextEditingController cvvController = TextEditingController();
  final TextEditingController cardHolderController = TextEditingController();

  String deliveryMethod = "Delivery";
  String paymentMethod = "Cash on Delivery";

  final _formKey = GlobalKey<FormState>();
  final _cardFormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    double deliveryFee = deliveryMethod == "Delivery" ? 20.0 : 0.0;
    double total = widget.subtotal + deliveryFee;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.brown,
        elevation: 0,
        title: Text("Checkout", style: AppStyles.textStylenamedetails),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.w),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Address Section
              Text("Delivery Address", style: AppStyles.textStylenamedetails2),
              SizedBox(height: 10.h),
              _buildInputField("Full Name", nameController),
              _buildInputField("Phone Number", phoneController, keyboard: TextInputType.phone),
              _buildInputField("Address / City", addressController),
              SizedBox(height: 20.h),

              //  Delivery Method
              Text("Delivery Method", style: AppStyles.textStylenamedetails2),
              SizedBox(height: 8.h),
              _buildRadioOption("Delivery", Icons.delivery_dining),
              _buildRadioOption("Pickup", "assets/icons/caf`e_shop.svg"),
              SizedBox(height: 20.h),

              //  Payment Method
              Text("Payment Method", style: AppStyles.textStylenamedetails2),
              SizedBox(height: 8.h),
              _buildPaymentOption("Cash on Delivery", Icons.payments_outlined),
              _buildPaymentOption("Visa / MasterCard", Icons.credit_card),

              if (paymentMethod == "Visa / MasterCard") ...[
                SizedBox(height: 20.h),
                Text("Card Details", style: AppStyles.textStylenamedetails2),
                Form(
                  key: _cardFormKey,
                  child: Column(
                    children: [
                      _buildInputField("Card Number", cardNumberController,
                          keyboard: TextInputType.number),
                      Row(
                        children: [
                          Expanded(
                              child: _buildInputField(
                                  "Expiry Date (MM/YY)", expiryDateController,
                                  keyboard: TextInputType.datetime)),
                          SizedBox(width: 10.w),
                          Expanded(
                              child: _buildInputField("CVV", cvvController,
                                  keyboard: TextInputType.number)),
                        ],
                      ),
                      _buildInputField("Card Holder Name", cardHolderController),
                    ],
                  ),
                ),
              ],

              SizedBox(height: 20.h),

              //  Order Summary
              Text("Order Summary", style: AppStyles.textStylenamedetails2),
              SizedBox(height: 10.h),
              _buildSummaryRow("Subtotal", "${widget.subtotal.toStringAsFixed(2)} EGP"),
              _buildSummaryRow("Delivery Fee", "${deliveryFee.toStringAsFixed(2)} EGP"),
              Divider(thickness: 1, color: Colors.grey.shade300),
              _buildSummaryRow("Total", "${total.toStringAsFixed(2)} EGP", isTotal: true),
              SizedBox(height: 30.h),

              //  Confirm Order Button
              Center(
                child: SizedBox(
                  width: double.infinity,
                  height: 55.h,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.brown,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25.r),
                      ),
                    ),
                    onPressed: () {
                      if (!_formKey.currentState!.validate()) return;

                      if (paymentMethod == "Visa / MasterCard") {
                        if (!_cardFormKey.currentState!.validate()) return;

                        // محاكاة الدفع (Simulation)
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Processing Visa Payment... 💳"),
                            duration: Duration(seconds: 2),
                          ),
                        );

                        Future.delayed(const Duration(seconds: 2), () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Payment Successful! 🎉"),
                              backgroundColor: Colors.green,
                            ),
                          );
                           MyNavigator.goTo(context, const OrderSuccessScreen(), type: NavigatorType.push);
                        });
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Order Confirmed (Cash on Delivery) 🏠"),
                            backgroundColor: Colors.green,
                          ),
                        );
                         MyNavigator.goTo(context, const OrderSuccessScreen(), type: NavigatorType.push);
                      }
                    },
                    child: Text(
                      "Confirm Order",
                      style: GoogleFonts.cairo(
                        color: Colors.white,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 📦 Widgets مساعدة
  Widget _buildInputField(String label, TextEditingController controller,
      {TextInputType keyboard = TextInputType.text}) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboard,
        validator: (val) => val == null || val.isEmpty ? "Required field" : null,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: GoogleFonts.cairo(color: Colors.grey[700]),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20.r),
            borderSide: BorderSide(color: AppColors.brown!.withOpacity(0.5)),
          ),
        ),
      ),
    );
  }

  Widget _buildRadioOption(String value, dynamic icon) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 5.h),
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: deliveryMethod == value ? AppColors.brown! : Colors.grey.shade300,
        ),
      ),
      child: Row(
        children: [
          icon is String
              ? SvgPicture.asset(icon, width: 24.w, height: 24.h, color: AppColors.brown)
              : Icon(icon, color: AppColors.brown),
          SizedBox(width: 10.w),
          Expanded(
            child: Text(value,
                style: GoogleFonts.cairo(
                    color: Colors.black, fontWeight: FontWeight.w500)),
          ),
          Radio<String>(
            value: value,
            groupValue: deliveryMethod,
            activeColor: AppColors.brown,
            onChanged: (val) => setState(() => deliveryMethod = val!),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentOption(String value, IconData icon) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 5.h),
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: paymentMethod == value ? AppColors.brown! : Colors.grey.shade300,
        ),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.brown),
          SizedBox(width: 10.w),
          Expanded(
            child: Text(value,
                style: GoogleFonts.cairo(
                    color: Colors.black, fontWeight: FontWeight.w500)),
          ),
          Radio<String>(
            value: value,
            groupValue: paymentMethod,
            activeColor: AppColors.brown,
            onChanged: (val) => setState(() => paymentMethod = val!),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String title, String value, {bool isTotal = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: GoogleFonts.cairo(
                fontSize: isTotal ? 18.sp : 16.sp,
                fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
                color: isTotal ? AppColors.brown : Colors.black,
              )),
          Text(value,
              style: GoogleFonts.cairo(
                fontSize: isTotal ? 18.sp : 16.sp,
                fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
                color: isTotal ? AppColors.brown : Colors.black,
              )),
        ],
      ),
    );
  }
}
