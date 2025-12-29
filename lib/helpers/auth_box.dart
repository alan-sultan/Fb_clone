import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthBox {
  final FirebaseAuth _fbAuth = FirebaseAuth.instance;
  final GoogleSignIn _googleLogin = GoogleSignIn();
  final FirebaseFirestore _cloud = FirebaseFirestore.instance;

  Stream<User?> get authStateChanges => _fbAuth.authStateChanges();

  User? get currentUser => _fbAuth.currentUser;

  Future<UserCredential?> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleLogin.signIn();
      if (googleUser == null) return null;

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final OAuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      print('Debug: Calling signInWithCredential');
      UserCredential userCredential =
          await _fbAuth.signInWithCredential(credential);
      print('Debug: signInWithCredential success');

      if (userCredential.user != null) {
        try {
          final userDoc = await _cloud
              .collection('users')
              .doc(userCredential.user!.uid)
              .get();

          if (!userDoc.exists) {
            await _cloud.collection('users').doc(userCredential.user!.uid).set({
              'uid': userCredential.user!.uid,
              'email': userCredential.user!.email,
              'displayName': userCredential.user!.displayName,
              'photoURL': userCredential.user!.photoURL,
              'createdAt': FieldValue.serverTimestamp(),
            });
          }
        } catch (e) {
          print('Firestore error during Google Sign-In (Login success ignored): $e');
        }
      }

      return userCredential;
    } catch (e) {
      print('Error signing in with Google: $e');
      rethrow;
    }
  }

  Future<UserCredential> signInWithEmail(String email, String password) async {
    try {
      return await _fbAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } catch (e) {
      print('Error signing in with Email: $e');
      rethrow;
    }
  }

  Future<UserCredential> signUpWithEmail({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
  }) async {
    try {
      UserCredential userCredential =
          await _fbAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (userCredential.user != null) {
        try {
          await _cloud.collection('users').doc(userCredential.user!.uid).set({
            'uid': userCredential.user!.uid,
            'email': email,
            'firstName': firstName,
            'lastName': lastName,
            'displayName': '$firstName $lastName',
            'createdAt': FieldValue.serverTimestamp(),
          });
        } catch (e) {
          print('Firestore error during Sign-Up (User created but profile failed): $e');
        }

        await userCredential.user!.updateDisplayName('$firstName $lastName');
      }

      return userCredential;
    } catch (e) {
      print('Error signing up with Email: $e');
      rethrow;
    }
  }

  Future<void> signOut() async {
    await _googleLogin.signOut();
    await _fbAuth.signOut();
  }
}
