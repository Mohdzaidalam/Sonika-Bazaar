import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:provider/provider.dart';
import 'package:rechargeapp/view/mobile_recharge/view_mobile_plans.dart';
import 'package:rechargeapp/widgets/custom_text_field.dart';
import '../../api_model/mobile_prepaid_model.dart';
import '../../provider/business_api_provider.dart';


//
// class MobileRechargeScreen extends StatefulWidget {
//   const MobileRechargeScreen({super.key});
//
//   @override
//   State<MobileRechargeScreen> createState() => _MobileRechargeScreenState();
// }
//
// class _MobileRechargeScreenState extends State<MobileRechargeScreen> with SingleTickerProviderStateMixin {
//   late AnimationController _animationController;
//   late Animation<double> _fadeAnimation;
//
//   @override
//   void initState() {
//     super.initState();
//     _animationController = AnimationController(
//       duration: const Duration(milliseconds: 800),
//       vsync: this,
//     );
//     _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
//       CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
//     );
//
//     Future.microtask(() {
//       final provider = Provider.of<BusinessApiProvider>(context, listen: false);
//       provider.fetchMobilePrepaidData();
//       _animationController.forward();
//     });
//   }
//
//   @override
//   void dispose() {
//     _animationController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFFDF2F8),
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: Colors.transparent,
//         foregroundColor: Colors.black87,
//         title: const Text(
//           'Mobile Recharge',
//           style: TextStyle(
//             fontSize: 24,
//             fontWeight: FontWeight.w600,
//             color: Colors.black87,
//           ),
//         ),
//         centerTitle: true,
//       ),
//       body: Consumer<BusinessApiProvider>(
//         builder: (context, provider, child) {
//           if (provider.isLoading) {
//             return _buildLoadingState();
//           }
//           if (provider.errorMessage != null) {
//             return _buildErrorState(provider.errorMessage!);
//           }
//           if (provider.operatorResponse == null) {
//             return _buildEmptyState();
//           }
//
//           final operators = provider.operatorResponse!.data.prepaidOperator ?? [];
//           final circles = provider.operatorResponse!.data.circle ?? [];
//
//           return FadeTransition(
//             opacity: _fadeAnimation,
//             child: Column(
//               children: [
//                 _buildHeader(),
//                 Expanded(
//                   child: ListView.builder(
//                     padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//                     itemCount: circles.length,
//                     itemBuilder: (context, index) {
//                       final circle = circles[index];
//                       return _buildCircleCard(circle, operators, index);
//                     },
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _buildHeader() {
//     return Container(
//       margin: const EdgeInsets.all(20),
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         gradient: const LinearGradient(
//           colors: [Color(0xFFEC4899), Color(0xFFF472B6)],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: const Color(0xFFEC4899).withOpacity(0.3),
//             blurRadius: 20,
//             offset: const Offset(0, 10),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           Container(
//             padding: const EdgeInsets.all(12),
//             decoration: BoxDecoration(
//               color: Colors.white.withOpacity(0.2),
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: const Icon(
//               Icons.phone_android,
//               color: Colors.white,
//               size: 28,
//             ),
//           ),
//           const SizedBox(width: 16),
//           const Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   'Quick Recharge',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 20,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//                 SizedBox(height: 4),
//                 Text(
//                   'Choose your operator and circle',
//                   style: TextStyle(
//                     color: Colors.white70,
//                     fontSize: 14,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildCircleCard(dynamic circle, List<dynamic> operators, int index) {
//     return AnimatedContainer(
//       duration: Duration(milliseconds: 300 + (index * 100)),
//       curve: Curves.easeOutBack,
//       margin: const EdgeInsets.only(bottom: 20),
//       child: Container(
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(20),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.08),
//               blurRadius: 15,
//               offset: const Offset(0, 5),
//             ),
//           ],
//         ),
//         child: Column(
//           children: [
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(20),
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [
//                     const Color(0xFFEC4899),
//                     const Color(0xFFBE185D),
//                   ],
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 ),
//                 borderRadius: const BorderRadius.only(
//                   topLeft: Radius.circular(20),
//                   topRight: Radius.circular(20),
//                 ),
//               ),
//               child: Row(
//                 children: [
//                   Container(
//                     padding: const EdgeInsets.all(8),
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.2),
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     child: const Icon(
//                       Icons.location_on,
//                       color: Colors.white,
//                       size: 20,
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: Text(
//                       circle.circleName ?? 'Unknown Circle',
//                       style: const TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.w600,
//                         color: Colors.white,
//                       ),
//                     ),
//                   ),
//                   Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.2),
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                     child: Text(
//                       '${operators.length} operators',
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 12,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             ListView.separated(
//               shrinkWrap: true,
//               physics: const NeverScrollableScrollPhysics(),
//               itemCount: operators.length,
//               separatorBuilder: (context, index) => Divider(
//                 height: 1,
//                 color: Colors.grey.shade200,
//               ),
//               itemBuilder: (context, opIndex) {
//                 final operator = operators[opIndex];
//                 return _buildOperatorTile(operator, circle);
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildOperatorTile(dynamic operator, dynamic circle) {
//     return InkWell(
//       onTap: () async {
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (_) => ViewMobilePlan(
//               operatorCode: operator.operatorCode ?? '',
//               operatorCircle: circle.circleCode ?? '',
//             ),
//           ),
//         );
//       },
//       borderRadius: BorderRadius.circular(0),
//       child: Container(
//         padding: const EdgeInsets.all(20),
//         child: Row(
//           children: [
//             Container(
//               width: 50,
//               height: 50,
//               decoration: BoxDecoration(
//                 gradient: const LinearGradient(
//                   colors: [
//                     Color(0xFFF472B6),
//                     Color(0xFFEC4899),
//                   ],
//                 ),
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Center(
//                 child: Text(
//                   (operator.operatorName ?? 'N/A').substring(0, 1).toUpperCase(),
//                   style: const TextStyle(
//                     color: Colors.white,
//                     fontSize: 20,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),
//             ),
//             const SizedBox(width: 16),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     operator.operatorName ?? 'Unknown Operator',
//                     style: const TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w600,
//                       color: Colors.black87,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Row(
//                     children: [
//                       Container(
//                         padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                         decoration: BoxDecoration(
//                           color: const Color(0xFFFCE7F3),
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         child: Text(
//                           'Code: ${operator.operatorCode ?? 'N/A'}',
//                           style: const TextStyle(
//                             fontSize: 12,
//                             color: Color(0xFFBE185D),
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                       ),
//                       const SizedBox(width: 8),
//                       Container(
//                         padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                         decoration: BoxDecoration(
//                           color: const Color(0xFFF0FDF4),
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         child: Text(
//                           'Commission: ${operator.commission ?? 0}%',
//                           style: const TextStyle(
//                             fontSize: 12,
//                             color: Color(0xFF15803D),
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: Colors.grey.shade100,
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: Icon(
//                 Icons.arrow_forward_ios,
//                 size: 16,
//                 color: Colors.grey.shade600,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildLoadingState() {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           const CircularProgressIndicator(
//             strokeWidth: 3,
//             valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFEC4899)),
//           ),
//           const SizedBox(height: 20),
//           Text(
//             'Loading operators...',
//             style: TextStyle(
//               fontSize: 16,
//               color: Colors.grey.shade600,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildErrorState(String error) {
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(40),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Container(
//               padding: const EdgeInsets.all(20),
//               decoration: BoxDecoration(
//                 color: const Color(0xFFFEF2F2),
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Icon(
//                 Icons.error_outline,
//                 size: 60,
//                 color: const Color(0xFFDC2626),
//               ),
//             ),
//             const SizedBox(height: 20),
//             Text(
//               'Oops! Something went wrong',
//               style: TextStyle(
//                 fontSize: 20,
//                 fontWeight: FontWeight.w600,
//                 color: Colors.grey.shade800,
//               ),
//             ),
//             const SizedBox(height: 10),
//             Text(
//               error,
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 fontSize: 14,
//                 color: Colors.grey.shade600,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildEmptyState() {
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(40),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Container(
//               padding: const EdgeInsets.all(20),
//               decoration: BoxDecoration(
//                 color: const Color(0xFFFDF2F8),
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Icon(
//                 Icons.phone_android_outlined,
//                 size: 60,
//                 color: const Color(0xFFEC4899),
//               ),
//             ),
//             const SizedBox(height: 20),
//             Text(
//               'No operators available',
//               style: TextStyle(
//                 fontSize: 20,
//                 fontWeight: FontWeight.w600,
//                 color: Colors.grey.shade800,
//               ),
//             ),
//             const SizedBox(height: 10),
//             Text(
//               'Please try again later',
//               style: TextStyle(
//                 fontSize: 14,
//                 color: Colors.grey.shade600,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

class MobileRechargeScreen extends StatefulWidget {
  const MobileRechargeScreen({super.key});

  @override
  State<MobileRechargeScreen> createState() => _MobileRechargeScreenState();
}

class _MobileRechargeScreenState extends State<MobileRechargeScreen> {
  final mobileNumberController = TextEditingController();
  final amountController = TextEditingController();

  PrepaidOperator? selectedOperator;
  Circle? selectedCircle;

  @override
  void initState() {
    super.initState();
    Provider.of<BusinessApiProvider>(context, listen: false)
        .fetchMobilePrepaidData();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<BusinessApiProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Prepaid Mobile Recharge',style: TextStyle(color: Colors.white),),
      foregroundColor: Colors.white,
      backgroundColor: Colors.pinkAccent,
      ),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : provider.errorMessage != null
          ? Center(child: Text(provider.errorMessage!))
          : Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Mobile Number*'),
              const SizedBox(height: 8),
              CustomTextField(
                controller: mobileNumberController,
                keyboardType: TextInputType.phone, label: 'Enter mobile', icon: Icons.phone,

              ),
              const SizedBox(height: 16),
              const Text('Operator*'),
              const SizedBox(height: 8),
              DropdownButtonFormField<PrepaidOperator>(
                value: selectedOperator,
                hint: const Text('Select Operator'),
                items: provider.operatorResponse?.data.prepaidOperator
                    .map(
                      (operator) => DropdownMenuItem(
                    value: operator,
                    child: Text(operator.operatorName ?? ''),
                  ),
                )
                    .toList() ??
                    [],
                onChanged: (value) {
                  setState(() {
                    selectedOperator = value;
                  });
                },
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              const Text('Circle*'),
              const SizedBox(height: 8),
              DropdownButtonFormField<Circle>(
                value: selectedCircle,
                hint: const Text('Select Circle'),
                items: provider.operatorResponse?.data.circle
                    .map(
                      (circle) => DropdownMenuItem(
                    value: circle,
                    child: Text(circle.circleName ?? ''),
                  ),
                )
                    .toList() ??
                    [],
                onChanged: (value) {
                  setState(() {
                    selectedCircle = value;
                  });
                },
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              const Text('Amount*'),
              const SizedBox(height: 8),
              CustomTextField(
                controller: amountController,
                keyboardType: TextInputType.number, label: 'Enter amount', icon: Icons.attach_money_outlined,

              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  final mobile = mobileNumberController.text.trim();
                  final amount = amountController.text.trim();
                  if (mobile.isEmpty ||
                      selectedOperator == null ||
                      selectedCircle == null ||
                      amount.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text('Please fill all fields')),
                    );
                  } else {
                    // Handle recharge logic
                    debugPrint(
                        'Mobile: $mobile, Operator: ${selectedOperator?.operatorName}, Circle: ${selectedCircle?.circleName}, Amount: $amount');
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text('Recharge Initiated')),
                    );
                  }
                },
                child: const Text('Proceed Recharge'),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (selectedOperator == null || selectedCircle == null) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Select operator and circle first')),
            );
            return;
          }
          Get.to(
            ViewMobilePlan(
              operatorCode: selectedOperator!.operatorCode ?? '',
              operatorCircle: selectedCircle!.circleCode ?? '',
            ),
          );
        },
        child: const Icon(Icons.view_list),
      ),

    );
  }
}
