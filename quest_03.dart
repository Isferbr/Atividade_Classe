import 'quest_01.dart'; // Importa a classe Pessoa

// ======================
// Classe Empregado (subclasse de Pessoa)
// ======================
class Empregado extends Pessoa {
  int _codigoSetor = 0;
  double _salarioBase = 0.0;
  double _imposto = 0.0;

  // Construtor padrão
  Empregado();

  // Construtor com parâmetros
  Empregado.comDados(
      String nome,
      String endereco,
      String telefone,
      this._codigoSetor,
      this._salarioBase,
      this._imposto)
      : super.comDados(nome, endereco, telefone);

  // Getters
  int get codigoSetor => _codigoSetor;
  double get salarioBase => _salarioBase;
  double get imposto => _imposto;

  // Setters
  set codigoSetor(int novoCodigo) => _codigoSetor = novoCodigo;
  set salarioBase(double novoSalario) => _salarioBase = novoSalario;
  set imposto(double novoImposto) => _imposto = novoImposto;

  // Método para calcular o salário líquido
  double calcularSalario() {
    return _salarioBase - (_salarioBase * _imposto);
  }

  // Exibir informações completas
  @override
  void exibirInfo() {
    super.exibirInfo();
    print('Código do Setor: $_codigoSetor');
    print('Salário Base: R\$ $_salarioBase');
    print('Imposto: ${_imposto * 100}%');
    print('Salário Líquido: R\$ ${calcularSalario()}');
  }
}

// ======================
// Teste da Classe Empregrado
// ======================
void main() {
  // Criando um empregado com o construtor padrão
  var emp1 = Empregado();
  emp1.nome = 'João Pereira';
  emp1.endereco = 'Rua das Laranjeiras, 123';
  emp1.telefone = '(11) 99999-9999';
  emp1.codigoSetor = 5;
  emp1.salarioBase = 3500.0;
  emp1.imposto = 0.1; // 10%

  print('--- Empregado 1 ---');
  emp1.exibirInfo();

  print('\n--- Empregado 2 ---');
  // Criando outro empregado com o construtor com parâmetros
  var emp2 = Empregado.comDados(
      'Ana Silva', 'Av. Central, 456', '(21) 98888-8888', 3, 5000.0, 0.15);
  emp2.exibirInfo();
}