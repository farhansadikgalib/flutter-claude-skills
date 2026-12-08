---
name: flutter-firebase
description: Keep Firebase in Flutter safe and affordable. Use when adding Firestore, Firebase Auth, Cloud Messaging or Crashlytics, or when the user mentions Firebase, security rules, snapshots or a surprising bill.
allowed-tools: Read, Edit, Grep, Bash(flutter analyze *), Bash(flutter test *)
---

## Rules
- Security rules change in the same commit as the query that needs them. Never
  ship `allow read, write: if true`.
- Rules are not filters. The query must itself be limited to what the rule allows.
- Every query has a `limit`. Every read is billed.
- Typed access through `withConverter`. No `Map<String, dynamic>` above `data/`.
- Use a stream only if the screen must update live. Otherwise `get()`.
- Read-then-write is a transaction. Counters are `FieldValue.increment`.
- The client is never trusted: prices, roles and balances are written by a
  function, not by the app.
- `firebase_options.dart` holds identifiers, not secrets. A service account key
  never goes in the app or the repo.

## Verify before finishing
- List each new query and the rule that permits it.
- Run the rules tests against the emulator. Never test on the production project.

## Example
```dart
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
```
