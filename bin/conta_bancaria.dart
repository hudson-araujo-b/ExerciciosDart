void main() {
  ContaCorrente cc1 = ContaCorrente();
  ContaCorrente cc2 = ContaCorrente();
  
  cc1.titular = 'Geraldo';
  cc2.titular = 'Heitor';
  cc1.saldo = 9254;
  cc2.saldo = 14762;
  
  cc1.depositar(461);
  cc1.sacar(738);
  cc1.transferencia(cc2, 150);
  cc1.extrato();
  
  cc2.depositar(1659);
  cc2.sacar(3184);
  cc2.extrato();
}

class ContaCorrente
{
  String titular = "";
  double saldo = 0;
  List<String> operacoes = [];
  
  void depositar(double valor)
  {
    saldo += valor;
    print('Novo depósito de R\$$valor.');
    operacoes.add('Depósito de R\$$valor. Novo saldo: R\$$saldo.');
  }
  void sacar(double valor)
  {
    if(saldo >= valor){
      saldo -= valor;
      print('Novo saque de R\$$valor.');
      operacoes.add('Saque de R\$$valor. Novo saldo: R\$$saldo.');
    }
    else{
      print('Saldo insuficiente para o saque.');
    }
  }

  void transferencia(ContaCorrente destinatario, double valor)
  {
    if(saldo >= valor){
      saldo -= valor;
      destinatario.saldo += valor;
      print('Nova transferência de R\$$valor para ${destinatario.titular}.');
      operacoes.add('Transferência de R\$$valor para ${destinatario.titular}. Novo saldo: R\$$saldo.');
      destinatario.operacoes.add('Transferência recebida de $titular no valor de R\$$valor. Novo saldo: R\$${destinatario.saldo}');
    }
    else{
      print('Saldo insuficiente para a transferência.');
    }
  }
  
  void extrato()
  {
    print('--- Extrato de $titular ---');
    for(String op in operacoes){
      print(op);
    }
    print('Saldo final: R\$$saldo \n');
  }
}
