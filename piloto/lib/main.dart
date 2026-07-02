import 'dart:io';

import 'package:flutter/material.dart';
import 'package:piloto/pagina.dart';
import 'package:piloto/perfil.dart';

//função principal que inicia o aplicativo
void main() {
  runApp(principal());
}

//classe de configuração do aplicativo
class principal extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(theme: ThemeData.dark(), home: Aplicativo());
  }
}
      
      //classe que representa a parte visual
class Aplicativo extends StatelessWidget {
  //fornecer prioridade a classe
  const Aplicativo({ super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Flutter é top! "),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: Center(
        //organizar em colunas
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //Container - é uma caixa
            Container(
              height: 200,
              width: 200,
              padding: EdgeInsets.only(top: 75),
              decoration: BoxDecoration(
                color: Color.fromARGB(255, 52, 52, 91),
                borderRadius: BorderRadius.all(Radius.circular(20)),
              ),
            ),

            Text("Olá mundo", style: TextStyle(fontSize: 30)),

            //widget de linha
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Icon(Icons.star, size: 50, color: Colors.blue),
                Icon(Icons.star, size: 50, color: Colors.blue),
                 
                    
              ],
            ),

            BottomNavigationBar(items: [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
              BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
              BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),

          ],
       
        ),
          ],
      ),
      ),
      drawer: Drawer(
        backgroundColor: Colors.deepPurple,
        child: ListView(
          //zerar padding
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              child: Text(
                "App Atom",
                style: TextStyle(color: Colors.white, fontSize: 50),
              ),
            ),
            ListTile(
              leading: Icon(Icons.account_circle),
              title: Text("Perfil"),
              onTap: () {
                print("Entrou no perfil");
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => Perfil() ));
              },
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text("Pagina Inicial"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => Pagina() ));
              },
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text("Configurações"),
              onTap: () {
                print("Entrou configurações");
              },
            ),
          ],
        ),
      ),
    );
    
  }
}
       