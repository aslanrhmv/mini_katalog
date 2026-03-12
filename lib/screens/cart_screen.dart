import 'package:flutter/material.dart';
import '../globals.dart';
import 'payment_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  double get toplamTutar {
    double toplam = 0;
    for (var urun in globalSepet) {
      toplam += urun.price;
    }
    return toplam;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sepetim'), backgroundColor: Colors.orange, foregroundColor: Colors.white),
      body: globalSepet.isEmpty
          ? const Center(child: Text('Sepetiniz şu an boş.', style: TextStyle(fontSize: 18, color: Colors.grey)))
          : Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: globalSepet.length,
              itemBuilder: (context, index) {
                final urun = globalSepet[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    leading: Image.asset(urun.imageUrl, width: 50, fit: BoxFit.contain),
                    title: Text(urun.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('${urun.price} TL', style: const TextStyle(color: Colors.orange)),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        setState(() {
                          globalSepet.removeAt(index);
                        });
                      },
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 10, offset: const Offset(0, -5))],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Toplam:', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    Text('${toplamTutar.toStringAsFixed(2)} TL', style: const TextStyle(fontSize: 22, color: Colors.orange, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 15),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const PaymentScreen()));
                    },
                    child: const Text('Ödemeye Geç', style: TextStyle(color: Colors.white, fontSize: 18)),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}