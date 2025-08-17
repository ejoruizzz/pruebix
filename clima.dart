import 'package:flutter/material.dart';

class Clima extends StatelessWidget {
  const Clima({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Clima'),
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: ListView(
          children: const [
            Text('2 de junio', style: TextStyle(color: Colors.grey)),
            Text('Londres',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            SizedBox(height: 12),
            Text('21°C',
                style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.amber)),
            Text('Nublado',
                style: TextStyle(fontSize: 20, color: Colors.grey)),
            SizedBox(height: 20),
            SeccionPestanas()
          ],
        ),
      ),
    );
  }
}

class SeccionPestanas extends StatelessWidget {
  const SeccionPestanas({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          const TabBar(
            labelColor: Colors.black,
            indicatorColor: Colors.black,
            tabs: [
              Tab(text: 'Hoy'),
              Tab(text: 'Esta Semana'),
            ],
          ),
          SizedBox(
            height: 400,
            child: TabBarView(
              children: [
                HoyTab(),
                Center(child: Text('Pronóstico no disponible')),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class HoyTab extends StatelessWidget {
  const HoyTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 24),
        const Text(
          'Temperaturas',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: const [
            TemperaturaHora(hora: '8 PM', temperatura: '21°C'),
            TemperaturaHora(hora: '11 PM', temperatura: '22°C'),
          ],
        ),
        const SizedBox(height: 24),
        const Text(
          'Detalles',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            DetalleClima(titulo: 'Mínima', valor: '21°C'),
            DetalleClima(titulo: 'Máxima', valor: '22°C'),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            DetalleClima(titulo: 'Presión', valor: '1020 Pa'),
            DetalleClima(titulo: 'Humedad', valor: '41%'),
          ],
        ),
      ],
    );
  }
}

class TemperaturaHora extends StatelessWidget {
  final String hora;
  final String temperatura;

  const TemperaturaHora({
    super.key,
    required this.hora,
    required this.temperatura,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(hora),
        const SizedBox(height: 4),
        const Icon(Icons.cloud, color: Colors.grey),
        const SizedBox(height: 4),
        Text(temperatura),
      ],
    );
  }
}

class DetalleClima extends StatelessWidget {
  final String titulo;
  final String valor;

  const DetalleClima({
    super.key,
    required this.titulo,
    required this.valor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(titulo, style: const TextStyle(color: Colors.grey)),
        const SizedBox(height: 4),
        Text(valor,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      ],
    );
  }
}
