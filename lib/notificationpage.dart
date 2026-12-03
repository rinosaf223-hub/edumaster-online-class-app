import 'package:firstproject/newarrive.dart';
import 'package:firstproject/orderconf.dart';
import 'package:firstproject/orderdeliverd.dart';
import 'package:firstproject/outdelivery.dart';
import 'package:firstproject/rewardpage.dart';
import 'package:firstproject/specialoffer.dart';
import 'package:flutter/material.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          "Notifications",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(15),

          children: [
            notificationTile(
              context,
              Icons.local_offer,
              "Special Offer",
              "Get 20% OFF on all Fruits today.",
              Colors.green,
              const Specialoffer(),
            ),

            notificationTile(
              context,
              Icons.shopping_bag,
              "Order Confirmed",
              "Your order has been placed successfully.",
              Colors.orange,
              const Orderconf(),
            ),

            notificationTile(
              context,
              Icons.local_shipping,
              "Out for Delivery",
              "Your groceries are on the way.",
              Colors.blue,
              const Outdelivery(),
            ),

            notificationTile(
              context,
              Icons.check_circle,
              "Order Delivered",
              "Your order has been delivered.",
              Colors.green,
              const Orderdeliverd(),
            ),

            notificationTile(
              context,
              Icons.card_giftcard,
              "Reward",
              "You earned 100 reward points.",
              Colors.purple,
              const RewardPage(),
            ),

            notificationTile(
              context,
              Icons.new_releases,
              "New Arrivals",
              "Fresh vegetables and fruits are available now.",
              Colors.teal,
              const Newarrive(),
            ),
          ],
        ),
      ),
    );
  }

  Widget notificationTile(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    Color color,
    Widget page,
  ) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 15),
      child: ListTile(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => page),
          );
        },
        leading: CircleAvatar(
          backgroundColor: color,
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios),
      ),
    );
  }
}
