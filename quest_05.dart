import 'quest_01.dart'; // Importa a classe Pessoa
import 'quest_03.dart'; // Importa a classe Empregado

// ======================
// Classe Operario
// ======================
class Operario extends Empregado {
  double _valorProducao = 0.0;
  double _comissao = 0.0; // porcentagem em decimal (ex: 0.1 = 10%)

  Operario();
  Operario.comDados(
      String nome,
      String endereco,
      String telefone,
      int codigoSetor,
      double salarioBase,
      double imposto,
      this._valorProducao,
      this._comissao)
      : super.comDados(nome, endereco, telefone, codigoSetor, salarioBase, imposto);

  // Getters e Setters
  double get valorProducao => _valorProducao;
  set valorProducao(double valor) => _valorProducao = valor;

  double get comissao => _comissao;
  set comissao(double valor) => _comissao = valor;

  // Sobrescreve calcularSalario para incluir comissão
  @override
  double calcularSalario() {
    return super.calcularSalario() + (_valorProducao * _comissao);
  }

  @override
  void exibirInfo() {
    super.exibirInfo();
    print('Valor da Produção: R\$ $_valorProducao');
    print('Comissão: ${_comissao * 100}%');
    print('Salário Total com Comissão: R\$ ${calcularSalario()}');
  }
}

// ======================
// Teste da Classe Operario
// ======================
void main() {
  var oper1 = Operario.comDados(
      'Paulo Santos',
      'Rua das Industrias, 200',
      '(11) 98888-3333',
      7,
      3000.0,
      0.1, // 10% de imposto
      5000.0, // valor da produção
      0.05); // 5% de comissão

  print('--- Operário 1 ---');
  oper1.exibirInfo();

  // Alterando produção e comissão via setters
  oper1.valorProducao = 6000.0;
  oper1.comissao = 0.08; // 8%
  print('\nApós atualização de produção e comissão:');
  oper1.exibirInfo();
}
