import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../orders/data/order_repository.dart';
import '../../orders/models/order.dart';

class AdminDashboardScreen extends ConsumerWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        backgroundColor: Colors.blueGrey[800],
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: StreamBuilder<List<AppOrder>>(
        stream: ref.watch(orderRepositoryProvider).watchAllOrders(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
                  const SizedBox(height: 16),
                  Text('Error: ${snapshot.error}', textAlign: TextAlign.center),
                ],
              ),
            );
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final orders = snapshot.data!;
          
          // Calculate statistics
          final totalOrders = orders.length;
          final pendingOrders = orders.where((o) => o.status == OrderStatus.pending).length;
          final confirmedOrders = orders.where((o) => o.status == OrderStatus.confirmed).length;
          final preparingOrders = orders.where((o) => o.status == OrderStatus.preparing).length;
          final readyOrders = orders.where((o) => o.status == OrderStatus.ready).length;
          final outForDeliveryOrders = orders.where((o) => o.status == OrderStatus.outForDelivery).length;
          final deliveredOrders = orders.where((o) => o.status == OrderStatus.delivered).length;
          final cancelledOrders = orders.where((o) => o.status == OrderStatus.cancelled).length;
          final totalRevenue = orders
              .where((o) => o.status == OrderStatus.delivered)
              .fold<double>(0, (sum, order) => sum + order.total);
          
          // Calculate average order value
          final completedOrders = orders.where((o) => o.status == OrderStatus.delivered).length;
          final avgOrderValue = completedOrders > 0 ? totalRevenue / completedOrders : 0.0;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Statistics Cards
                const Text(
                  'Overview',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 1.5,
                  children: [
                    _StatCard(
                      title: 'Total Orders',
                      value: totalOrders.toString(),
                      icon: Icons.shopping_bag,
                      color: Colors.blue,
                    ),
                    _StatCard(
                      title: 'Pending',
                      value: pendingOrders.toString(),
                      icon: Icons.pending,
                      color: Colors.orange,
                    ),
                    _StatCard(
                      title: 'Confirmed',
                      value: confirmedOrders.toString(),
                      icon: Icons.check_circle_outline,
                      color: Colors.blue,
                    ),
                    _StatCard(
                      title: 'Preparing',
                      value: preparingOrders.toString(),
                      icon: Icons.restaurant,
                      color: Colors.indigo,
                    ),
                    _StatCard(
                      title: 'Ready',
                      value: readyOrders.toString(),
                      icon: Icons.inventory_2,
                      color: Colors.teal,
                    ),
                    _StatCard(
                      title: 'Out for Delivery',
                      value: outForDeliveryOrders.toString(),
                      icon: Icons.local_shipping,
                      color: Colors.purple,
                    ),
                    _StatCard(
                      title: 'Delivered',
                      value: deliveredOrders.toString(),
                      icon: Icons.check_circle,
                      color: Colors.green,
                    ),
                    _StatCard(
                      title: 'Cancelled',
                      value: cancelledOrders.toString(),
                      icon: Icons.cancel,
                      color: Colors.red,
                    ),
                    _StatCard(
                      title: 'Revenue',
                      value: '₦${totalRevenue.toStringAsFixed(0)}',
                      icon: Icons.attach_money,
                      color: Colors.green,
                    ),
                    _StatCard(
                      title: 'Avg Order',
                      value: '₦${avgOrderValue.toStringAsFixed(0)}',
                      icon: Icons.analytics,
                      color: Colors.amber,
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                
                // Recent Orders
                const Text(
                  'Recent Orders',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                if (orders.isEmpty)
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.inbox, size: 80, color: Colors.grey[400]),
                        const SizedBox(height: 16),
                        Text(
                          'No orders yet',
                          style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  )
                else
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: orders.take(5).length,
                    itemBuilder: (context, index) {
                      final order = orders[index];
                      return _OrderCard(order: order);
                    },
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 32, color: color),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
          ],
        ),
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  final AppOrder order;

  const _OrderCard({required this.order});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: _getStatusColor(order.status).withValues(alpha: 0.2),
          child: Icon(Icons.receipt, color: _getStatusColor(order.status)),
        ),
        title: Text('Order #${order.id.substring(0, 8)}'),
        subtitle: Text('${_formatDate(order.createdAt)} • ₦${order.total.toStringAsFixed(0)}'),
        trailing: _StatusBadge(status: order.status),
        onTap: () {
          // TODO: Navigate to order detail
        },
      ),
    );
  }

  Color _getStatusColor(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return Colors.orange;
      case OrderStatus.confirmed:
        return Colors.blue;
      case OrderStatus.preparing:
        return Colors.indigo;
      case OrderStatus.ready:
        return Colors.teal;
      case OrderStatus.outForDelivery:
        return Colors.purple;
      case OrderStatus.delivered:
        return Colors.green;
      case OrderStatus.cancelled:
        return Colors.red;
      case OrderStatus.sourcingAtMarket:
        return Colors.blue;
      case OrderStatus.inTransit:
        return Colors.purple;
      case OrderStatus.readyForPickup:
        return Colors.green;
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}

class _StatusBadge extends StatelessWidget {
  final OrderStatus status;

  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: _getStatusColor(status).withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        status.displayTitle,
        style: TextStyle(
          fontSize: 12,
          color: _getStatusColor(status),
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Color _getStatusColor(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return Colors.orange;
      case OrderStatus.confirmed:
        return Colors.blue;
      case OrderStatus.preparing:
        return Colors.indigo;
      case OrderStatus.ready:
        return Colors.teal;
      case OrderStatus.outForDelivery:
        return Colors.purple;
      case OrderStatus.delivered:
        return Colors.green;
      case OrderStatus.cancelled:
        return Colors.red;
      case OrderStatus.sourcingAtMarket:
        return Colors.blue;
      case OrderStatus.inTransit:
        return Colors.purple;
      case OrderStatus.readyForPickup:
        return Colors.green;
    }
  }
}
