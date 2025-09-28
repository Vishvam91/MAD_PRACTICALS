void main(){
  Bank mytran1 = new Bank(10000);
  print(mytran1.amount);

  mytran1.Deposite(15000);
  mytran1.GetBalance();
  mytran1.Withdraw(5000);
  mytran1.GetBalance();
}
class Bank{
  dynamic amount = 0;
  Bank(amount){
    this.amount = amount;
  }
  Deposite(amount){
    this.amount = this.amount + amount;
  }
  Withdraw(amount){
    this.amount = this.amount - amount;
  }
  GetBalance(){
    print("Current Balance is ${this.amount}");
  }
}

