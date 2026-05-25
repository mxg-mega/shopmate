import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:logging/logging.dart';

/// Migration script to update existing Firestore users to the new schema
/// 
/// This script handles:
/// 1. Renaming role from 'business_owner' to 'shop_owner'
/// 2. Adding missing fields: photoURL, address, isVerified, createdAt, updatedAt, fcmToken
/// 3. Setting default values for new fields
/// 
/// Run this script with: dart run scripts/migrate_users.dart
Future<void> main() async {
  final logger = Logger('UserMigration');
  logger.info('Starting user migration...');
  
  final firestore = FirebaseFirestore.instance;
  final usersCollection = firestore.collection('users');
  
  try {
    // Get all users
    final snapshot = await usersCollection.get();
    
    if (snapshot.docs.isEmpty) {
      logger.info('No users found. Migration complete.');
      return;
    }
    
    logger.info('Found ${snapshot.docs.length} users to migrate.');
    
    int migratedCount = 0;
    int errorCount = 0;
    
    // Process each user
    for (final doc in snapshot.docs) {
      try {
        final data = doc.data();
        final userId = doc.id;
        
        logger.fine('Processing user: $userId');
        
        // Create updated data with new schema
        final updatedData = Map<String, dynamic>.from(data);
        
        // 1. Update role name if needed
        if (updatedData['role'] == 'business_owner') {
          updatedData['role'] = 'shop_owner';
          logger.fine('  - Updated role: business_owner -> shop_owner');
        }
        
        // 2. Add missing fields with defaults
        if (!updatedData.containsKey('photoURL')) {
          updatedData['photoURL'] = null;
          logger.fine('  - Added photoURL: null');
        }
        
        if (!updatedData.containsKey('address')) {
          updatedData['address'] = null;
          logger.fine('  - Added address: null');
        }
        
        if (!updatedData.containsKey('isVerified')) {
          updatedData['isVerified'] = false;
          logger.fine('  - Added isVerified: false');
        }
        
        if (!updatedData.containsKey('createdAt')) {
          // Use existing timestamp or current time
          if (updatedData.containsKey('timestamp')) {
            updatedData['createdAt'] = updatedData['timestamp'];
          } else {
            updatedData['createdAt'] = FieldValue.serverTimestamp();
          }
          logger.fine('  - Added createdAt');
        }
        
        if (!updatedData.containsKey('updatedAt')) {
          updatedData['updatedAt'] = FieldValue.serverTimestamp();
          logger.fine('  - Added updatedAt');
        }
        
        if (!updatedData.containsKey('fcmToken')) {
          updatedData['fcmToken'] = null;
          logger.fine('  - Added fcmToken: null');
        }
        
        // Update the document
        await usersCollection.doc(userId).update(updatedData);
        
        migratedCount++;
        logger.info('  ✓ User $userId migrated successfully');
        
      } catch (e) {
        errorCount++;
        logger.severe('  ✗ Error migrating user ${doc.id}: $e');
      }
    }
    
    logger.info('\nMigration Summary:');
    logger.info('  Total users: ${snapshot.docs.length}');
    logger.info('  Successfully migrated: $migratedCount');
    logger.info('  Errors: $errorCount');
    logger.info('Migration complete!');
    
  } catch (e) {
    logger.severe('Fatal error during migration: $e');
    rethrow;
  }
}
