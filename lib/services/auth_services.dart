/*
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Inscription
  Future<String?> inscription({
    required String nom,
    required String prenom,
    required String email,
    required String password,
  }) async {
    try {
      // 1. Créer l'utilisateur dans Firebase Auth
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      User? user = result.user;

      // 2. Stocker les infos supplémentaires dans Firestore
      await _firestore.collection('utilisateurs').doc(user!.uid).set({
        'nom': nom,
        'prenom': prenom,
        'email': email,
        'dateInscription': FieldValue.serverTimestamp(),
      });

      return null; // Pas d'erreur
    } on FirebaseAuthException catch (e) {
      return e.message; // Message d'erreur Firebase
    } catch (e) {
      return 'Une erreur est survenue';
    }
  }

  // Connexion
  Future<String?> connexion(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  // Déconnexion
  Future<void> deconnexion() async {
    await _auth.signOut();
  }

  // Récupérer l'utilisateur actuel
  User? get utilisateurCourant => _auth.currentUser;
}
*/
// lib/services/auth_services.dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Modèle utilisateur
  User? get utilisateurCourant => _auth.currentUser;

  // Récupérer les informations complètes de l'utilisateur depuis Firestore
  Future<Map<String, dynamic>?> getUtilisateurInfos() async {
    try {
      User? user = _auth.currentUser;
      if (user == null) return null;

      DocumentSnapshot doc = await _firestore
          .collection('utilisateurs')
          .doc(user.uid)
          .get();

      if (doc.exists) {
        return {
          'uid': user.uid,
          'email': user.email,
          ...doc.data() as Map<String, dynamic>,
        };
      }
      return null;
    } catch (e) {
      print('❌ Erreur récupération utilisateur: $e');
      return null;
    }
  }

  // Inscription
  Future<String?> inscription({
    required String nom,
    required String prenom,
    required String email,
    required String password,
  }) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      User? user = result.user;

      if (user == null) return "Erreur lors de la création de l'utilisateur";

      await _firestore.collection('utilisateurs').doc(user.uid).set({
        'nom': nom,
        'prenom': prenom,
        'email': email,
        'dateInscription': FieldValue.serverTimestamp(),
        'totalQuiz': 0,
        'totalPoints': 0,
        'meilleurScore': 0,
      });

      print("✅ Inscription réussie pour $email");
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    } on FirebaseException catch (e) {
      if (e.code == 'not-found' ||
          (e.message?.contains('database does not exist') ?? false)) {
        return "Erreur de configuration : La base de données n'existe pas.";
      }
      return "Erreur lors de l'enregistrement des données";
    } catch (e) {
      return 'Une erreur est survenue';
    }
  }

  // Mettre à jour les statistiques après un quiz
  Future<void> mettreAJourStatistiques(int score, int totalQuestions) async {
    try {
      User? user = _auth.currentUser;
      if (user == null) return;

      DocumentReference userRef = _firestore
          .collection('utilisateurs')
          .doc(user.uid);

      await _firestore.runTransaction((transaction) async {
        DocumentSnapshot snapshot = await transaction.get(userRef);

        if (snapshot.exists) {
          int totalQuiz = (snapshot['totalQuiz'] ?? 0) + 1;
          int totalPoints = (snapshot['totalPoints'] ?? 0) + score;
          int meilleurScore = snapshot['meilleurScore'] ?? 0;

          if (score > meilleurScore) {
            meilleurScore = score;
          }

          transaction.update(userRef, {
            'totalQuiz': totalQuiz,
            'totalPoints': totalPoints,
            'meilleurScore': meilleurScore,
            'dernierScore': score,
            'dernierQuiz': FieldValue.serverTimestamp(),
          });
        }
      });

      print("✅ Statistiques mises à jour pour ${user.email}");
    } catch (e) {
      print('❌ Erreur mise à jour stats: $e');
    }
  }

  // Connexion
  Future<String?> connexion(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  // Déconnexion
  Future<void> deconnexion() async {
    await _auth.signOut();
  }

  // 🔐 MOT DE PASSE OUBLIÉ - Envoyer un email de réinitialisation
  Future<String?> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
      print("✅ Email de réinitialisation envoyé à $email");
      return null; // Succès
    } on FirebaseAuthException catch (e) {
      print("❌ Erreur resetPassword: ${e.message}");

      // Gérer les différentes erreurs
      switch (e.code) {
        case 'invalid-email':
          return 'L\'adresse email n\'est pas valide.';
        case 'user-not-found':
          return 'Aucun utilisateur trouvé avec cet email.';
        case 'network-request-failed':
          return 'Problème de connexion internet. Veuillez réessayer.';
        default:
          return 'Une erreur est survenue: ${e.message}';
      }
    } catch (e) {
      print("❌ Erreur inconnue: $e");
      return 'Une erreur est survenue. Veuillez réessayer.';
    }
  }
}
