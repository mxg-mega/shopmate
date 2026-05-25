import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../auth/providers/auth_provider.dart';
import '../../catalog/data/product_listing_repository.dart';
import '../../catalog/models/product_listing.dart';
import '../widgets/listing_form_sheet.dart';

class BusinessOwnerProductsScreen extends ConsumerWidget {
  const BusinessOwnerProductsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authStateProvider);
    if (user == null) return const SizedBox();

    final listingsAsync = ref.watch(productListingRepositoryProvider).watchOwnerListings(user.id);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Listings'),
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle_outline),
            onPressed: () => _showAddListingSheet(context, user.id, user.name),
            tooltip: 'Add New Listing',
          ),
        ],
      ),
      body: StreamBuilder<List<ProductListing>>(
        stream: listingsAsync,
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

          final listings = snapshot.data!;
          if (listings.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.storefront, size: 80, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    'No listings yet',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Add your first product listing to get started',
                    style: TextStyle(color: Colors.grey[500]),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () => _showAddListingSheet(context, user.id, user.name),
                    icon: const Icon(Icons.add),
                    label: const Text('Add Listing'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1565C0),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    ),
                  ),
                ],
              ),
            );
          }

          final pendingListings = listings.where((l) => l.status == ListingStatus.pending).toList();
          final approvedListings = listings.where((l) => l.status == ListingStatus.approved).toList();
          final rejectedListings = listings.where((l) => l.status == ListingStatus.rejected).toList();

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (pendingListings.isNotEmpty) ...[
                _SectionHeader(title: 'Pending Review', count: pendingListings.length, color: Colors.orange),
                ...pendingListings.map((l) => _ListingCard(listing: l, canEdit: true)),
                const SizedBox(height: 16),
              ],
              if (approvedListings.isNotEmpty) ...[
                _SectionHeader(title: 'Approved', count: approvedListings.length, color: Colors.green),
                ...approvedListings.map((l) => _ListingCard(listing: l, canEdit: false)),
                const SizedBox(height: 16),
              ],
              if (rejectedListings.isNotEmpty) ...[
                _SectionHeader(title: 'Rejected', count: rejectedListings.length, color: Colors.red),
                ...rejectedListings.map((l) => _ListingCard(listing: l, canEdit: true, showReason: true)),
              ],
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddListingSheet(context, user.id, user.name),
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Add Listing'),
      ),
    );
  }

  void _showAddListingSheet(BuildContext context, String ownerId, String ownerName) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => ListingFormSheet(
        ownerId: ownerId,
        ownerName: ownerName,
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final int count;
  final Color color;

  const _SectionHeader({
    required this.title,
    required this.count,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 20,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              count.toString(),
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: color),
            ),
          ),
        ],
      ),
    );
  }
}

class _ListingCard extends ConsumerWidget {
  final ProductListing listing;
  final bool canEdit;
  final bool showReason;

  const _ListingCard({
    required this.listing,
    required this.canEdit,
    this.showReason = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(8),
                    image: listing.imageUrl.isNotEmpty
                        ? DecorationImage(
                            image: NetworkImage(listing.imageUrl),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  child: listing.imageUrl.isEmpty
                      ? Icon(Icons.image, color: Colors.grey[400])
                      : null,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        listing.productName,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        listing.category,
                        style: TextStyle(color: Colors.grey[600], fontSize: 12),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          _PriceChip(label: 'Retail', price: listing.retailPrice),
                          const SizedBox(width: 8),
                          _PriceChip(label: 'Wholesale', price: listing.wholesalePrice),
                        ],
                      ),
                    ],
                  ),
                ),
                _StatusChip(status: listing.status),
              ],
            ),
            if (showReason && listing.rejectionReason != null) ...[
              const Divider(height: 24),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red[50],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(Icons.info_outline, size: 16, color: Colors.red[700]),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Reason: ${listing.rejectionReason}',
                        style: TextStyle(color: Colors.red[700], fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            if (canEdit) ...[
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton.icon(
                    onPressed: () => _showEditSheet(context, ref),
                    icon: const Icon(Icons.edit, size: 18),
                    label: const Text('Edit'),
                  ),
                  const SizedBox(width: 8),
                  TextButton.icon(
                    onPressed: () => _confirmDelete(context, ref),
                    icon: Icon(Icons.delete, size: 18, color: Colors.red[700]),
                    label: Text('Delete', style: TextStyle(color: Colors.red[700])),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _showEditSheet(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => ListingFormSheet(
        ownerId: listing.ownerId,
        ownerName: listing.ownerName,
        existingListing: listing,
      ),
    );
  }

  void _confirmDelete(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Delete Listing?'),
        content: Text('Are you sure you want to delete "${listing.productName}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              ref.read(productListingRepositoryProvider).deleteListing(listing.id);
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Listing deleted successfully')),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red[700]),
            child: const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

class _PriceChip extends StatelessWidget {
  final String label;
  final double price;

  const _PriceChip({required this.label, required this.price});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.green[50],
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        '$label: ₦${price.toStringAsFixed(0)}',
        style: TextStyle(fontSize: 11, color: Colors.green[800], fontWeight: FontWeight.w500),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  final ListingStatus status;

  const _StatusChip({required this.status});

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color textColor;

    switch (status) {
      case ListingStatus.pending:
        bgColor = Colors.orange[50]!;
        textColor = Colors.orange[800]!;
        break;
      case ListingStatus.approved:
        bgColor = Colors.green[50]!;
        textColor = Colors.green[800]!;
        break;
      case ListingStatus.rejected:
        bgColor = Colors.red[50]!;
        textColor = Colors.red[800]!;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        status.displayName,
        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: textColor),
      ),
    );
  }
}
