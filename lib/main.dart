import 'package:flutter/material.dart';
import 'estudiante.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculadora de Promedio',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final nombreController = TextEditingController();
  final nota1Controller = TextEditingController();
  final nota2Controller = TextEditingController();
  final nota3Controller = TextEditingController();

  String resultado = "";
  bool aprobado = false;

  InputDecoration campo(String texto, IconData icono) {
    return InputDecoration(
      labelText: texto,
      prefixIcon: Icon(icono),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
      ),
    );
  }

  void calcularPromedio() {
  try {
    String nombre = nombreController.text;

    double nota1 = double.parse(nota1Controller.text);
    double nota2 = double.parse(nota2Controller.text);
    double nota3 = double.parse(nota3Controller.text);

    // VALIDACIÓN
    if (nota1 < 0 || nota1 > 100 ||
        nota2 < 0 || nota2 > 100 ||
        nota3 < 0 || nota3 > 100) {
      throw Exception(
        "Las notas deben estar entre 0 y 100.",
      );
    }

    Estudiante estudiante =
        Estudiante(nombre, nota1, nota2, nota3);

    double promedio = estudiante.calcularPromedio();
    String estado = estudiante.obtenerEstado();

    setState(() {
      aprobado = estado == "Aprobado";

      resultado =
          "👤 Estudiante: $nombre\n\n"
          "📊 Promedio: ${promedio.toStringAsFixed(2)}\n\n"
          "${aprobado ? "🟢" : "🔴"} Estado: $estado";
    });
  } catch (e) {
    setState(() {
      resultado =
          "⚠️ Error:\n"
          "Las notas deben ser números entre 0 y 100.";
      aprobado = false;
    });
  }
}

  void limpiarCampos() {
    nombreController.clear();
    nota1Controller.clear();
    nota2Controller.clear();
    nota3Controller.clear();

    setState(() {
      resultado = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF4F46E5),
              Color(0xFFEEF2FF),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 10),

                const CircleAvatar(
                  radius: 45,
                  child: Icon(
                    Icons.school,
                    size: 45,
                  ),
                ),

                const SizedBox(height: 15),

                const Text(
                  "Calculadora de Promedio",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 5),

                const Text(
                  "Sistema de Evaluación Académica",
                  style: TextStyle(
                    color: Colors.white70,
                  ),
                ),

                const SizedBox(height: 25),

                Card(
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        TextField(
                          controller: nombreController,
                          decoration: campo(
                            "Nombre del estudiante",
                            Icons.person,
                          ),
                        ),

                        const SizedBox(height: 15),

                        TextField(
                          controller: nota1Controller,
                          keyboardType:
                              TextInputType.number,
                          decoration: campo(
                            "Nota 1",
                            Icons.book,
                          ),
                        ),

                        const SizedBox(height: 15),

                        TextField(
                          controller: nota2Controller,
                          keyboardType:
                              TextInputType.number,
                          decoration: campo(
                            "Nota 2",
                            Icons.book,
                          ),
                        ),

                        const SizedBox(height: 15),

                        TextField(
                          controller: nota3Controller,
                          keyboardType:
                              TextInputType.number,
                          decoration: campo(
                            "Nota 3",
                            Icons.book,
                          ),
                        ),

                        const SizedBox(height: 25),

                        SizedBox(
                          width: double.infinity,
                          height: 55,
                          child: ElevatedButton.icon(
                            onPressed: calcularPromedio,
                            icon: const Icon(
                                Icons.calculate),
                            label: const Text(
                              "Calcular",
                              style: TextStyle(
                                fontSize: 18,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 10),

                        SizedBox(
                          width: double.infinity,
                          height: 55,
                          child: OutlinedButton.icon(
                            onPressed: limpiarCampos,
                            icon: const Icon(Icons.clear),
                            label: const Text(
                              "Limpiar",
                              style: TextStyle(
                                fontSize: 18,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                if (resultado.isNotEmpty)
                  Card(
                    elevation: 10,
                    color: aprobado
                        ? Colors.green.shade50
                        : Colors.red.shade50,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(25),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          Icon(
                            aprobado
                                ? Icons.check_circle
                                : Icons.error,
                            color: aprobado
                                ? Colors.green
                                : Colors.red,
                            size: 50,
                          ),

                          const SizedBox(height: 10),

                          Text(
                            resultado,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight:
                                  FontWeight.w600,
                              color: aprobado
                                  ? Colors.green.shade800
                                  : Colors.red.shade800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}