import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

const gold = Color(0xFFFFCA28);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: 'AIzaSyC6m1qKEb5frhwPnd7etaxgKtrvaqoZedo',
      appId: '1:43955381080:android:be51864b5f05b69894bb2d',
      messagingSenderId: '43955381080',
      projectId: 'rider-cecde',
      storageBucket: 'rider-cecde.firebasestorage.app',
    ),
  );
  runApp(const RiderApp());
}

class RiderApp extends StatelessWidget {
  const RiderApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RIDER',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0A0A0A),
        colorScheme: const ColorScheme.dark(primary: gold),
        useMaterial3: true,
      ),
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (c, s) {
          if (s.connectionState == ConnectionState.waiting) {
            return const Scaffold(
                body: Center(child: CircularProgressIndicator()));
          }
          return s.data == null ? const LoginPage() : const HomePage();
        },
      ),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final email = TextEditingController();
  final pass = TextEditingController();
  bool signup = false;
  String role = 'customer';
  bool loading = false;

  Future<void> submit() async {
    setState(() => loading = true);
    try {
      final auth = FirebaseAuth.instance;
      if (signup) {
        final cred = await auth.createUserWithEmailAndPassword(
            email: email.text.trim(), password: pass.text.trim());
        await FirebaseFirestore.instance
            .collection('users')
            .doc(cred.user!.uid)
            .set({'email': email.text.trim(), 'role': role});
      } else {
        await auth.signInWithEmailAndPassword(
            email: email.text.trim(), password: pass.text.trim());
      }
    } on FirebaseAuthException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.message ?? e.code)));
      }
    }
    if (mounted) setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(padding: const EdgeInsets.all(24), children: [
          const SizedBox(height: 60),
          const Text('RIDER',
              style: TextStyle(
                  fontSize: 44, fontWeight: FontWeight.w900, color: gold)),
          const Text('Bihar ki apni ride'),
          const SizedBox(height: 40),
          TextField(
              controller: email,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                  labelText: 'Email', border: OutlineInputBorder())),
          const SizedBox(height: 16),
          TextField(
              controller: pass,
              obscureText: true,
              decoration: const InputDecoration(
                  labelText: 'Password (min 6)',
                  border: OutlineInputBorder())),
          if (signup) ...[
            const SizedBox(height: 16),
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'customer', label: Text('Customer')),
                ButtonSegment(value: 'captain', label: Text('Captain')),
              ],
              selected: {role},
              onSelectionChanged: (v) => setState(() => role = v.first),
            ),
          ],
          const SizedBox(height: 24),
          SizedBox(
            height: 52,
            child: FilledButton(
              onPressed: loading ? null : submit,
              child: Text(signup ? 'SIGN UP' : 'LOGIN'),
            ),
          ),
          TextButton(
            onPressed: () => setState(() => signup = !signup),
            child: Text(signup
                ? 'Account hai? Login karo'
                : 'Naya account banao'),
          ),
        ]),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    return FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
      future: FirebaseFirestore.instance.collection('users').doc(uid).get(),
      builder: (c, s) {
        if (!s.hasData) {
          return const Scaffold(
              body: Center(child: CircularProgressIndicator()));
        }
        final role = s.data!.data()?['role'] ?? 'customer';
        return Scaffold(
          appBar: AppBar(
            title: Text(role == 'captain' ? 'RIDER CAPTAIN' : 'RIDER'),
            actions: [
              IconButton(
                  icon: const Icon(Icons.logout),
                  onPressed: () => FirebaseAuth.instance.signOut()),
            ],
          ),
          body: role == 'captain' ? const CaptainPage() : const CustomerPage(),
        );
      },
    );
  }
}

class CustomerPage extends StatefulWidget {
  const CustomerPage({super.key});
  @override
  State<CustomerPage> createState() => _CustomerPageState();
}

class _CustomerPageState extends State<CustomerPage> {
  final pickup = TextEditingController();
  final drop = TextEditingController();
  String type = 'Bike';

  Future<void> book() async {
    if (pickup.text.trim().isEmpty || drop.text.trim().isEmpty) return;
    await FirebaseFirestore.instance.collection('rides').add({
      'customerId': FirebaseAuth.instance.currentUser!.uid,
      'pickup': pickup.text.trim(),
      'drop': drop.text.trim(),
      'type': type,
      'status': 'requested',
      'createdAt': FieldValue.serverTimestamp(),
    });
    drop.clear();
    if (mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Ride request bhej di')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    return ListView(padding: const EdgeInsets.all(20), children: [
      const Text('Where are you going?',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
      const SizedBox(height: 16),
      TextField(
          controller: pickup,
          decoration: const InputDecoration(
              labelText: 'Pickup location', border: OutlineInputBorder())),
      const SizedBox(height: 12),
      TextField(
          controller: drop,
          decoration: const InputDecoration(
              labelText: 'Drop location', border: OutlineInputBorder())),
      const SizedBox(height: 12),
      SegmentedButton<String>(
        segments: const [
          ButtonSegment(value: 'Bike', label: Text('Bike')),
          ButtonSegment(value: 'Auto', label: Text('Auto')),
          ButtonSegment(value: 'Cab', label: Text('Cab')),
        ],
        selected: {type},
        onSelectionChanged: (v) => setState(() => type = v.first),
      ),
      const SizedBox(height: 16),
      SizedBox(
          height: 52,
          child: FilledButton(onPressed: book, child: const Text('FIND A RIDE'))),
      const SizedBox(height: 24),
      const Text('Meri rides',
          style: TextStyle(color: gold, fontWeight: FontWeight.bold)),
      StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestore.instance
            .collection('rides')
            .where('customerId', isEqualTo: uid)
            .snapshots(),
        builder: (c, s) {
          if (!s.hasData) return const SizedBox();
          final docs = s.data!.docs;
          if (docs.isEmpty) return const Text('Abhi koi ride nahi');
          return Column(
            children: docs.map((d) {
              final r = d.data();
              return Card(
                child: ListTile(
                  title: Text('${r['pickup']} → ${r['drop']}'),
                  subtitle: Text('${r['type']} • ${r['status']}'),
                ),
              );
            }).toList(),
          );
        },
      ),
    ]);
  }
}

class CaptainPage extends StatelessWidget {
  const CaptainPage({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    final rides = FirebaseFirestore.instance.collection('rides');
    return ListView(padding: const EdgeInsets.all(20), children: [
      const Text('Captain dashboard',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
      const SizedBox(height: 20),
      const Text('RIDE REQUESTS',
          style: TextStyle(color: gold, fontWeight: FontWeight.bold)),
      StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: rides.where('status', isEqualTo: 'requested').snapshots(),
        builder: (c, s) {
          if (!s.hasData) return const SizedBox();
          final docs = s.data!.docs;
          if (docs.isEmpty) return const Text('Abhi koi request nahi');
          return Column(
            children: docs.map((d) {
              final r = d.data();
              return Card(
                child: ListTile(
                  title: Text('${r['pickup']} → ${r['drop']}'),
                  subtitle: Text('${r['type']}'),
                  trailing: FilledButton(
                    onPressed: () => d.reference
                        .update({'status': 'accepted', 'captainId': uid}),
                    child: const Text('ACCEPT'),
                  ),
                ),
              );
            }).toList(),
          );
        },
      ),
      const SizedBox(height: 24),
      const Text('MERI RIDES',
          style: TextStyle(color: gold, fontWeight: FontWeight.bold)),
      StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: rides.where('captainId', isEqualTo: uid).snapshots(),
        builder: (c, s) {
          if (!s.hasData) return const SizedBox();
          final docs = s.data!.docs;
          if (docs.isEmpty) return const Text('Abhi koi accepted ride nahi');
          return Column(
            children: docs.map((d) {
              final r = d.data();
              final done = r['status'] == 'completed';
              return Card(
                child: ListTile(
                  title: Text('${r['pickup']} → ${r['drop']}'),
                  subtitle: Text('${r['status']}'),
                  trailing: done
                      ? const Icon(Icons.check_circle, color: gold)
                      : OutlinedButton(
                          onPressed: () =>
                              d.reference.update({'status': 'completed'}),
                          child: const Text('COMPLETE'),
                        ),
                ),
              );
            }).toList(),
          );
        },
      ),
    ]);
  }
}
