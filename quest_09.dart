import 'quest_07.dart'; // Importa a classe Aminal

// ======================
// Classe Veterinario
// ======================
class Veterinario {
  String _nome = "";

  Veterinario(this._nome);

  String get nome => _nome;
  set nome(String valor) {
    if (valor.isNotEmpty) _nome = valor;
  }

  // Método examinar: recebe qualquer Animal
  void examinar(Animal animal) {
    print("👨‍⚕️ Veterinário $_nome está examinando ${animal.nome}...");
    animal.emitirSom(); // comportamento polimórfico
    print(""); // linha em branco para separar
  }
}

// ======================
// Programa principal (teste)
// ======================
void main() {
  // Criação dos animais
  var cachorro = Cachorro.comDados("Rex", "Labrador");
  var cavalo = Cavalo.comDados("Pé de Pano", "Mangalarga");
  var gato = Gato.comDados("Mimi", "Siamês");

  // Criação do veterinário
  var vet = Veterinario("Dr. João");

  print("=== Exame dos Animais ===");
  vet.examinar(cachorro);
  vet.examinar(cavalo);
  vet.examinar(gato);
}