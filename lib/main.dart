
import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: EcopointPage()));
}

class EcopointPage extends StatefulWidget {
  const EcopointPage({super.key});

  @override
  State<EcopointPage> createState() => _EcopointPageState();
}

class _EcopointPageState extends State<EcopointPage> {
  bool showOptions = false;
  String message = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ecopoint #1242')), // Baseado no mockup [cite: 24]
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (message.isNotEmpty) Text(message),
            const SizedBox(height: 20),
            
            // Botão Inicial 
            ElevatedButton(
              onPressed: () => setState(() => showOptions = true),
              child: const Text('Report Status'),
            ),

            if (showOptions) ...[
              const SizedBox(height: 20),
              // Opção "Full" [cite: 11]
              ElevatedButton(
                onPressed: () {}, // Apenas seleciona
                child: const Text('Full'),
              ),
              const SizedBox(height: 20),
              // Botão de Confirmação com a KEY que o teste pede 
              ElevatedButton(
                key: const Key('confirm_report_btn'),
                onPressed: () {
                  setState(() {
                    message = "Obrigado pela sua contribuição!"; // [cite: 12]
                    showOptions = false;
                  });
                },
                child: const Text('Confirm Report'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}