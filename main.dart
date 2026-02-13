import 'package:flutter/material.dart';

void main() {
  runApp(ClimaApp());
}

// Widget principal
class ClimaApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App Clima Simulado',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomeScreen(),
    );
  }
}

// ================= PANTALLA PRINCIPAL =================

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Clima Actual"), centerTitle: true),
      body: Container(
        padding: EdgeInsets.all(20),
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Nombre de la ciudad
            Text(
              "Quito",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 20),

            // Icono del clima
            Icon(Icons.wb_sunny, size: 100, color: Colors.orange),

            SizedBox(height: 20),

            // Temperatura simulada
            Text("22°C", style: TextStyle(fontSize: 40)),

            SizedBox(height: 30),

            // Botón para navegar
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => DetailScreen()),
                );
              },
              child: Text("Ver Detalles"),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= PANTALLA DE DETALLES =================

class DetailScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detalles del Clima")),
      body: Container(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            // Fila con humedad y viento
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    Icon(Icons.water_drop, color: Colors.blue),
                    SizedBox(height: 5),
                    Text("Humedad"),
                    Text("60%"),
                  ],
                ),
                Column(
                  children: [
                    Icon(Icons.air, color: Colors.grey),
                    SizedBox(height: 5),
                    Text("Viento"),
                    Text("15 km/h"),
                  ],
                ),
              ],
            ),

            SizedBox(height: 30),

            Text(
              "Pronóstico Próximos Días",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 15),

            // Lista del pronóstico
            Expanded(
              child: ListView(
                children: [
                  ListTile(
                    leading: Icon(Icons.cloud),
                    title: Text("Lunes"),
                    trailing: Text("18°C"),
                  ),
                  ListTile(
                    leading: Icon(Icons.wb_sunny),
                    title: Text("Martes"),
                    trailing: Text("23°C"),
                  ),
                  ListTile(
                    leading: Icon(Icons.beach_access),
                    title: Text("Miércoles"),
                    trailing: Text("20°C"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
