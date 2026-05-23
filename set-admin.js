const admin = require('firebase-admin');
// Initialize with your service account key from Firebase Console
const serviceAccount = require('./service-account.json');

admin.initializeApp({
  credential: admin.credential.cert(serviceAccount)
});

const uid = 'YOUR_FIREBASE_AUTH_UID_HERE'; // Get this from Firebase Auth tab

admin.auth().setCustomUserClaims(uid, { role: 'admin' })
  .then(() => console.log('Congratulations Muhammad, you are now the Admin!'))
  .catch(error => console.error(error));
