import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';


void main() {
  runApp(Pagina());
}

class Pagina extends StatelessWidget {
  const Pagina({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(backgroundColor: Colors.blue, title: Text("pagina")),
           body: Center(
          child: Column(
            children: [
              Image.network('https://images.ctfassets.net/3mv54pzvptwz/55YLwKPDnRXkqMBITRpWbC/0c2aefc04afa455c20e9ca0d209698e0/53174188191_42d4c831ae_o.jpg',
               width: 300, height: 300),
              SizedBox(height: 20),
              Text("O que é Flutter?", style: TextStyle(fontSize: 20)),

              Text('''Flutter é um framework de desenvolvimento de aplicativos móveis criado pelo Google. Ele permite que os desenvolvedores criem aplicativos nativos para iOS e Android usando uma única base de código. Flutter é conhecido por sua alta performance, facilidade de uso e capacidade de criar interfaces de usuário bonitas e personalizadas.''', textAlign: TextAlign.center,), //text 

              //criando lista
              ListTile(leading: Icon(Icons.arrow_circle_right_outlined),
              title: Text("Statefull: com estado dinâmico, a tela muda, ex: placar, pontos")), //ListTile

              ListTile(leading: Icon(Icons.arrow_circle_right_outlined),
              title: Text("Stateless: Imutável, a tela sempre é a mesma")),

              ElevatedButton(onPressed: () {}, child: Text("clique aqui")),
           
            ],
          ),
        ),
      ),
    );
  }
}