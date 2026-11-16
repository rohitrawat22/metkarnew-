import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';

enum OrderFilterStatus { pending, inProgress, completed }

class OrderItemEntity {
  final String name;
  final String price;

  const OrderItemEntity({required this.name, required this.price});
}

class OrderEntity {
  final String orderId;
  final String customerName;
  final String ratingOrBadge;
  final bool isRating;
  final String totalPrice;
  final int itemCount;
  final List<OrderItemEntity> items;
  OrderFilterStatus status;
  final String? preparingSubtitle;

  OrderEntity({
    required this.orderId,
    required this.customerName,
    required this.ratingOrBadge,
    this.isRating = true,
    required this.totalPrice,
    required this.itemCount,
    required this.items,
    required this.status,
    this.preparingSubtitle,
  });
}

/// GetX controller managing incoming and in-progress vendor customer orders.
class OrdersController extends GetxController {
  final RxBool isStoreOnline = true.obs;
  final Rx<OrderFilterStatus> selectedFilter = OrderFilterStatus.pending.obs;

  final RxList<OrderEntity> orders = <OrderEntity>[
    OrderEntity(
      orderId: '#ORD-8821',
      customerName: 'Elena Rostova',
      ratingOrBadge: '4.9 Customer Rating',
      isRating: true,
      totalPrice: '₹425',
      itemCount: 4,
      items: const [
        OrderItemEntity(name: 'Organic Avocados (x2)', price: '₹12.00'),
        OrderItemEntity(name: 'Almond Milk 1L', price: '₹5.50'),
        OrderItemEntity(name: 'Organic White Quinoa 500g', price: '₹299.00'),
        OrderItemEntity(name: 'Pink Rock Salt 1kg', price: '₹108.50'),
      ],
      status: OrderFilterStatus.pending,
    ),
    OrderEntity(
      orderId: '#ORD-8822',
      customerName: 'Marcus Thorne',
      ratingOrBadge: 'New Customer',
      isRating: false,
      totalPrice: '₹186',
      itemCount: 2,
      items: const [
        OrderItemEntity(name: 'Sourdough Bread', price: '₹62'),
        OrderItemEntity(name: 'Local Honey 250g', price: '₹120'),
      ],
      status: OrderFilterStatus.pending,
    ),
    OrderEntity(
      orderId: '#ORD-8819',
      customerName: 'Sarah Jenkins',
      ratingOrBadge: '4.8 Customer Rating',
      isRating: true,
      totalPrice: '₹659',
      itemCount: 8,
      items: const [
        OrderItemEntity(name: 'Cold Pressed Coconut Oil 500ml', price: '₹320'),
        OrderItemEntity(name: 'Stoneground Whole Wheat Atta 5kg', price: '₹285'),
        OrderItemEntity(name: 'Biodegradable Carry Bags (x4)', price: '₹54'),
      ],
      status: OrderFilterStatus.inProgress,
      preparingSubtitle:
          'Preparing 8 items for eco-delivery. Driver assigned: David K.',
    ),
    OrderEntity(
      orderId: '#ORD-8815',
      customerName: 'Aarav Patel',
      ratingOrBadge: '5.0 Customer Rating',
      isRating: true,
      totalPrice: '₹340',
      itemCount: 3,
      items: const [
        OrderItemEntity(name: 'Organic Green Tea 250g', price: '₹190'),
        OrderItemEntity(name: 'Pure Jaggery Powder 500g', price: '₹150'),
      ],
      status: OrderFilterStatus.completed,
    ),
  ].obs;

  List<OrderEntity> get filteredOrders {
    return orders.where((o) => o.status == selectedFilter.value).toList();
  }

  int get pendingCount =>
      orders.where((o) => o.status == OrderFilterStatus.pending).length;
  int get inProgressCount =>
      orders.where((o) => o.status == OrderFilterStatus.inProgress).length;
  int get completedCount =>
      orders.where((o) => o.status == OrderFilterStatus.completed).length;

  void setFilter(OrderFilterStatus filter) {
    selectedFilter.value = filter;
  }

  void toggleStoreOnline(bool val) {
    isStoreOnline.value = val;
  }

  void acceptOrder(OrderEntity order) async {
    final result = await Get.toNamed(
      AppRoutes.newOrderDetail,
      arguments: {
        'orderId': order.orderId,
        'customerName': order.customerName,
        'customerRating':
            order.isRating ? order.ratingOrBadge.split(' ').first : '4.9',
        'estimatedEarnings': '₹319',
      },
    );

    if (result is Map && result['action'] == 'rejected') {
      orders.remove(order);
    } else if (result != null) {
      order.status = OrderFilterStatus.inProgress;
      orders.refresh();
    }
  }

  void rejectOrder(OrderEntity order) {
    Get.defaultDialog(
      title: 'Reject Order?',
      middleText: 'Are you sure you want to decline ${order.orderId}?',
      textConfirm: 'Decline',
      textCancel: 'Keep Order',
      confirmTextColor: Colors.white,
      buttonColor: const Color(0xFFDC2626),
      cancelTextColor: const Color(0xFF64748B),
      onConfirm: () {
        orders.remove(order);
        Get.back();
        Get.snackbar(
          'Order Declined',
          'Order ${order.orderId} was rejected.',
          snackPosition: SnackPosition.BOTTOM,
        );
      },
    );
  }

  void markAsPrepared(OrderEntity order) async {
    final result = await Get.toNamed(
      AppRoutes.orderPreparedDetail,
      arguments: {
        'orderId': order.orderId,
        'customerName': order.customerName,
        'customerAddress': '123 Eco Way, Greenfield',
        'placedTime': 'Oct 24, 2023 at 10:42 AM',
      },
    );

    if (result == true) {
      order.status = OrderFilterStatus.completed;
      orders.refresh();
      Get.snackbar(
        'Order Ready',
        'Order ${order.orderId} marked as completed for delivery dispatch.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.brandGreenDark,
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );
    }
  }
}
