import 'package:flutter/material.dart';
import 'login_screen.dart';

class SprintAssignmentScreen extends StatefulWidget {
  const SprintAssignmentScreen({super.key});

  @override
  State<SprintAssignmentScreen> createState() => _SprintAssignmentScreenState();
}

class _SprintAssignmentScreenState extends State<SprintAssignmentScreen> {
  @override
  void initState() {
    super.initState();
    // Redirigir al Login después de 4 segundos
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const LoginScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'METODOLOGIAS AGILES LRPD',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 40),
              const Text(
                'Asignacion de Sprint',
                style: TextStyle(
                  color: Color(0xFF1E3A5F),
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Sistema de Ventas e Inventario\nFerreteria Jesus',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF2563EB),
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 40),
              Container(
                width: 200,
                height: 1.5,
                color: const Color(0xFF2563EB),
              ),
              const SizedBox(height: 40),
              const Text(
                'Desarrollador Asignado:',
                style: TextStyle(
                  color: Colors.white38,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Campos Mora Sebastian',
                style: TextStyle(
                  color: Color(0xFF3B82F6),
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Rol: Desarrollador Backend & Base de Datos',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                ),
              ),
              const Text(
                'Scrum Master: Andrea',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Sprint: 1 | Proyecto: Ferreteria Jesus | Curso: Metodologias Agiles LRPD',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
