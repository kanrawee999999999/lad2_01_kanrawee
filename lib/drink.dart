class Drink{
  String drinkName;
  double pricePerCup;
  double quantity;
  double total =0;
  double discount =0;

  Drink (this.drinkName,this.pricePerCup,this.quantity);

  double calculateTotal(){
    total = pricePerCup * quantity;
    return total;
  }
  double calculateDiscount(){
    if (quantity>=6){
      discount = total*15/100;
    }
    else{
      discount = 0;
    }
    return discount;
  }
  double calculateNetPice(){
    double totalNet = total-discount;
    return totalNet;
  }
}

void main(){
  Drink d1 = Drink("ชาไทย",45,6);

  print(d1.calculateTotal());
  print(d1.calculateDiscount());
  print(d1.calculateNetPice());
}