import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'profile_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
        title: Text("HomePage"),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.notifications)),
          IconButton(onPressed: () {}, icon: Icon(Icons.settings)),
          IconButton(onPressed: () {}, icon: Icon(Icons.logout)),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.add),
      ),

      drawer: NavigationDrawer(
        children: [
          DrawerHeader(
            child: UserAccountsDrawerHeader(
              accountName: Text("Jihan Mujhaid"),
              accountEmail: Text("jihanmujahid100@gmail.com"),
        
            ),
          ),
          ListTile(
            onTap: () {},
            leading: Icon(Icons.home),
            title: Text("Home"),
          ),
          ListTile(
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return ProfilePage();
                  },
                ),
              );
            },
            leading: Icon(Icons.person),
            title: Text("Profile"),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Text(
              "Hello,Welcome to my app!",
              style: GoogleFonts.lobster(
                textStyle: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
            ),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueGrey,
                foregroundColor: Colors.white,
                fixedSize: Size(100, 20),
              ),
              child: Text("Click"),
            ),
            SizedBox(height: 20),
            TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(
                backgroundColor: Colors.brown,
                foregroundColor: Colors.white,
                fixedSize: Size(100, 20),
                shape: ContinuousRectangleBorder(),
              ),
              child: Text("Hello"),
            ),
            SizedBox(height: 20),

            OutlinedButton(onPressed: () {}, child: Text("OutlinedButton")),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.network(
                  "https://www.google.com/search?sca_esv=c80f17597cc87406&sxsrf=AE3TifOqVzOysxdqYMbVYr9kIftmsWvMjQ:1764847572520&udm=2&fbs=AIIjpHxU7SXXniUZfeShr2fp4giZ1Y6MJ25_tmWITc7uy4KIeuYzzFkfneXafNx6OMdA4MQRJc_t_TQjwHYrzlkIauOK_IaFSQcTHs2AgJbmYqOLNr-gBKF7I3dfcWHoQ8Rv9DjgCkddkmI70Eyfx6YeKCiQpQ6vp-564Wh7Ux48nEGedWNIKpMOjgODVmfE1geG6VKILIklDXLwRh1QTq_557DgED4jgQ&q=flutter+image&sa=X&ved=2ahUKEwi0-ZHF6aORAxXGTGwGHZEEN_EQtKgLegQIFxAB&biw=1366&bih=592&dpr=1.41#sv=CAMSVhoyKhBlLU9SWl9BbzlPZEl5ODFNMg5PUlpfQW85T2RJeTgxTToOam5XcXpjeXV2NmxXdk0gBCocCgZtb3NhaWMSEGUtT1JaX0FvOU9kSXk4MU0YADABGAcgg9WInQ0wAkoKCAIQAhgCIAIoAg",
                   height: 350,
                   fit: BoxFit.fill,
                 ),
                
              ],
            ),
          ],
        ),
      ),
    );
  }
}