import 'package:flutter/material.dart';

class Sixteenthpage extends StatelessWidget {
  const Sixteenthpage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Padding(
            padding: const EdgeInsets.all(18.0),
            child: Text(
              'Tabs Demo',
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),
          backgroundColor: Colors.blue,
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(60),
            child: TabBar(
              indicatorColor: Colors.white,
              indicatorSize: TabBarIndicatorSize.tab,
              indicatorWeight: 4,
              tabs: [
                Column(
                  children: [
                    Icon(Icons.arrow_outward_sharp, color: Colors.white),
                    Text('Calls', style: TextStyle(color: Colors.white)),
                  ],
                ),
                Column(
                  children: [
                    Icon(Icons.call_missed, color: Colors.white),
                    Text('Missed', style: TextStyle(color: Colors.white)),
                  ],
                ),
                Column(
                  children: [
                    Icon(Icons.south_west, color: Colors.white),
                    Text('Received', style: TextStyle(color: Colors.white)),
                  ],
                ),
              ],
            ),
          ),
        ),
        body: TabBarView(
          children: [
            Column(
              children: [
                _buildlist('A', 'Arun ', Colors.green, 'arun@example.com'),
                _buildlist('B', 'Babu ', Colors.green, 'babu@example.com'),
                _buildlist('C', 'carlin ', Colors.green, 'carlin@example.com'),
                _buildlist('D', 'Davit ', Colors.green, 'davit@example.com'),
                _buildlist('E', 'Esha ', Colors.green, 'esha@example.com'),
                _buildlist(
                  'F',
                  ' Fathima',
                  Colors.green,
                  'fathima@example.com',
                ),
                _buildlist('G', 'Ganga ', Colors.green, 'ganga@example.com'),
                _buildlist('H', 'Hameed ', Colors.green, 'hameed@example.com'),
              ],
            ),
            Column(
              children: [
                _buildlist('A', 'Arun ', Colors.red, 'arun@example.com'),
                _buildlist('B', 'Babu ', Colors.red, 'babu@example.com'),
                _buildlist('C', 'carlin ', Colors.red, 'carlin@example.com'),
                _buildlist('D', 'Davit ', Colors.red, 'davit@example.com'),
                _buildlist('E', 'Esha ', Colors.red, 'esha@example.com'),
                _buildlist('F', ' Fathima', Colors.red, 'fathima@example.com'),
                _buildlist('G', 'Ganga ', Colors.red, 'ganga@example.com'),
                _buildlist('H', 'Hameed ', Colors.red, 'hameed@example.com'),
              ],
            ),
            Column(
              children: [
                _buildlist(
                  'A',
                  'Arun ',
                  Colors.blue,
                  'arun@example.com',
                  () => _showAlert(context),
                ),
                _buildlist(
                  'B',
                  'Babu ',
                  Colors.blue,
                  'babu@example.com',
                  () => _showBottomSheet(context),
                ),
                _buildlist(
                  'C',
                  'carlin ',
                  Colors.blue,
                  'carlin@example.com',
                  () => _showSnackBar(context),
                ),
                _buildlist(
                  'D',
                  'Davit ',
                  Colors.blue,
                  'davit@example.com',
                  () => _showCall(context),
                ),
                _buildlist(
                  'E',
                  'Esha ',
                  Colors.blue,
                  'esha@example.com',
                  () => _showall(context),
                ),
                _buildlist(
                  'F',
                  ' Fathima',
                  Colors.blue,
                  'fathima@example.com',
                  () => _showBottomall(context),
                ),
                _buildlist(
                  'G',
                  'Ganga ',
                  Colors.blue,
                  'ganga@example.com',
                  () => _showSnackapp(context),
                ),
                _buildlist(
                  'H',
                  'Hameed ',
                  Colors.blue,
                  'hameed@example.com',
                  () => _showBottomapp(context),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showSnackBar(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Hello Carlin'),
        backgroundColor: Colors.blue,
        duration: const Duration(seconds: 2), // Auto-dismisses after 2 seconds
        action: SnackBarAction(
          label: 'Undo',
          textColor: Colors.white,
          onPressed: () {},
        ),
      ),
    );
  }

  void _showSnackapp(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Text('1 Message '),
            Icon(Icons.message, color: Colors.white),
          ],
        ),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2), // Auto-dismisses after 2 seconds
        action: SnackBarAction(
          label: 'Archive',
          textColor: Colors.white,
          onPressed: () {},
        ),
      ),
    );
  }

  void _showBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        // Gives rounded top corners to the sheet
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return Container(
          height: 250, // Sets how tall the sheet is
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min, // Hugs the contents tightly
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Options',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              ListTile(
                leading: const Icon(Icons.share),
                title: const Text('Share Contact'),
                onTap: () {
                  Navigator.pop(context); // Closes the bottom sheet
                },
              ),
              ListTile(
                leading: const Icon(Icons.delete, color: Colors.red),
                title: const Text(
                  'Delete Contact',
                  style: TextStyle(color: Colors.red),
                ),
                onTap: () {
                  Navigator.pop(context); // Closes the bottom sheet
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showBottomapp(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        // Gives rounded top corners to the sheet
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return Container(
          height: 250, // Sets how tall the sheet is
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min, // Hugs the contents tightly
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Email',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              ListTile(
                leading: const Icon(Icons.mail, color: Colors.blue),
                title: const Text(
                  'Send Mail',
                  style: TextStyle(color: Colors.blue),
                ),
                onTap: () {
                  Navigator.pop(context); // Closes the bottom sheet
                },
              ),
              ListTile(
                leading: const Icon(Icons.delete, color: Colors.red),
                title: const Text(
                  'Delete Mail',
                  style: TextStyle(color: Colors.red),
                ),
                onTap: () {
                  Navigator.pop(context); // Closes the bottom sheet
                },
              ),
              ListTile(
                leading: const Icon(Icons.share),
                title: const Text('Share Mail'),
                onTap: () {
                  Navigator.pop(context); // Closes the bottom sheet
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showBottomall(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        // Gives rounded top corners to the sheet
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return Container(
          height: 250, // Sets how tall the sheet is
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min, // Hugs the contents tightly
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Call Info',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              ListTile(
                leading: const Icon(Icons.call, color: Colors.red),
                title: const Text(
                  'Outgoing',
                  style: TextStyle(color: Colors.red),
                ),
                onTap: () {
                  Navigator.pop(context); // Closes the bottom sheet
                },
              ),
              ListTile(
                leading: const Icon(Icons.call, color: Colors.green),
                title: const Text(
                  'Incomming',
                  style: TextStyle(color: Colors.green),
                ),
                onTap: () {
                  Navigator.pop(context); // Closes the bottom sheet
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showCall(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Calls'),
          content: const Text('Switch the SIM to call'),
          actions: [
            TextButton(
              onPressed: () {
                // 2. This line closes the alert dialog
                Navigator.of(context).pop();
              },
              child: const Text('SIM 1'),
            ),
            TextButton(
              onPressed: () {
                // 2. This line closes the alert dialog
                Navigator.of(context).pop();
              },
              child: const Text(' SIM 2'),
            ),
            TextButton(
              onPressed: () {
                // 2. This line closes the alert dialog
                Navigator.of(context).pop();
              },
              child: const Text('Cancel'),
            ),
          ],
        );
      },
    );
  }

  void _showall(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete'),
          content: const Text('Delete a contact permanantly'),
          actions: [
            TextButton(
              onPressed: () {
                // 2. This line closes the alert dialog
                Navigator.of(context).pop();
              },
              child: const Text('Trash'),
            ),
            TextButton(
              onPressed: () {
                // 2. This line closes the alert dialog
                Navigator.of(context).pop();
              },
              child: const Text(' Move'),
            ),
          ],
        );
      },
    );
  }

  void _showAlert(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Hello!'),
          content: const Text('This is a simple alert dialog.'),
          actions: [
            TextButton(
              onPressed: () {
                // 2. This line closes the alert dialog
                Navigator.of(context).pop();
              },
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildlist(
    String letter,
    String name,
    Color color,
    String mail, [
    VoidCallback? ontap,
  ]) {
    return GestureDetector(
      onTap: ontap,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: Text(
            letter,
            style: TextStyle(color: Colors.white, fontSize: 15),
          ),
        ),
        title: Text(name, style: TextStyle(color: Colors.black)),
        subtitle: Text(mail, style: TextStyle(color: Colors.grey)),
      ),
    );
  }
}
