import 'package:cloud_firestore/cloud_firestore.dart';

import 'shared.dart';

// #region skill
class FirestoreItems {
  FirestoreItems(this._db);
  final FirebaseFirestore _db;

  CollectionReference<Item> get _items => _db.collection('items').withConverter(
        fromFirestore: (snap, _) => Item.fromJson({...?snap.data(), 'id': snap.id}),
        toFirestore: (item, _) => item.toJson(),
      );

  // Bounded, and scoped to the owner so security rules can allow the query.
  Stream<List<Item>> watchMine(String uid) => _items
      .where('ownerId', isEqualTo: uid)
      .limit(50)
      .snapshots()
      .map((snap) => [for (final doc in snap.docs) doc.data()]);
}
// #endregion
