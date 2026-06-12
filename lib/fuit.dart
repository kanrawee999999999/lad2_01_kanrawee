class Fruit{
  String fruitName;
   double pricePerKg;
   double weight;
   double total =0;
   double discount =0;
   double totalNet =0;
  Fruit (this.fruitName,this.pricePerKg,this.weight);

  double calculateTotal(){
    total = pricePerKg*weight;
    return total;
  }
  double calculateDiscount(){
    total = pricePerKg*weight;

    if (total>=500){
      discount = total*0.1;
    }
    else{
      discount = total * 0;
    }
    return discount;
  }
  double calculateNetPice(){
    totalNet = total-discount;
    return totalNet;
  }
}

void main(){
  Fruit f1 = Fruit("Durian",220,3);

  print(f1.calculateTotal());
  print(f1.calculateDiscount());
  print(f1.calculateNetPice());
}