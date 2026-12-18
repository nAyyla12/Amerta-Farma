import 'package:flutter/material.dart';

import 'product_data.dart';

class Order {
  final String orderNumber;
  final List<CartItem> items;
  final int subtotal;
  final int shippingCost;
  final String shippingName;
  final int total;
  final String paymentMethod;
  final DateTime createdAt;
  final String status;

  const Order({
    required this.orderNumber,
    required this.items,
    required this.subtotal,
    required this.shippingCost,
    required this.shippingName,
    required this.total,
    required this.paymentMethod,
    required this.createdAt,
    this.status = 'Diproses',
  });

  Order copyWith({String? status}) {
    return Order(
      orderNumber: orderNumber,
      items: items,
      subtotal: subtotal,
      shippingCost: shippingCost,
      shippingName: shippingName,
      total: total,
      paymentMethod: paymentMethod,
      createdAt: createdAt,
      status: status ?? this.status,
    );
  }
}

class OrderController {
  static final ValueNotifier<List<Order>> orders = ValueNotifier<List<Order>>(
    [],
  );

  static void addOrder(Order order) {
    orders.value = [order, ...orders.value];
  }

  static void updateStatus(String orderNumber, String status) {
    orders.value = orders.value.map((order) {
      if (order.orderNumber == orderNumber) {
        return order.copyWith(status: status);
      }
      return order;
    }).toList();
  }
}
