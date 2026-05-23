const { onDocumentCreated } = require("firebase-functions/v2/firestore");
const admin = require("firebase-admin");

admin.initializeApp();

/**
 * Cloud Function to verify order total price on the server-side.
 * Re-calculates price based on Retail/Wholesale logic from GEMINI.md.
 * Adds deliveryFee (distance-based) and itemCollectionFee.
 */
exports.verifyOrderPrice = onDocumentCreated("orders/{orderId}", async (event) => {
  const snapshot = event.data;
  if (!snapshot) return;

  const orderData = snapshot.data();
  const items = orderData.items || [];
  let subtotal = 0;

  try {
    // 1. Re-calculate subtotal using server-side product prices
    for (const item of items) {
      const productDoc = await admin.firestore().collection("products").doc(item.productId).get();
      
      if (productDoc.exists) {
        const productData = productDoc.data();
        
        // Logic from GEMINI.md: quantity >= wholesaleThreshold use wholesalePrice
        const wholesaleThreshold = productData.wholesaleThreshold || 5;
        const isWholesale = item.quantity >= wholesaleThreshold;
        const pricePerItem = isWholesale ? productData.wholesalePrice : productData.retailPrice;
        
        subtotal += pricePerItem * item.quantity;
      }
    }

    // 2. Calculate Fees defined in GEMINI.md
    // Note: Numeric values are placeholders as they are not specified in GEMINI.md
    const distanceKm = orderData.deliveryDistance || 0;
    const DELIVERY_FEE_BASE = 500; // NGN
    const DELIVERY_FEE_PER_KM = 200; // NGN
    const deliveryFee = DELIVERY_FEE_BASE + (DELIVERY_FEE_PER_KM * distanceKm);

    // itemCollectionFee: fixed per order or per heavy item as per GEMINI.md
    // TODO: Implement logic to check for "heavy" items if specific product weight data becomes available
    const itemCollectionFee = 250; 

    // 3. Final Total
    const calculatedTotal = subtotal + deliveryFee + itemCollectionFee;

    // 4. Update the order with verified calculation
    return snapshot.ref.update({
      calculatedSubtotal: subtotal,
      deliveryFee: deliveryFee,
      itemCollectionFee: itemCollectionFee,
      totalPrice: calculatedTotal,
      isPriceVerified: true,
      verifiedAt: admin.firestore.FieldValue.serverTimestamp(),
    });

  } catch (error) {
    console.error("Error verifying order price:", error);
    return snapshot.ref.update({
      priceVerificationError: error.message,
      isPriceVerified: false,
    });
  }
});
