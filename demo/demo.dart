doMulti(a, b) => a * b;

void main() {
  var mytotal = doSum(70, 85, 90);
  print("Total is $mytotal");

  var myper = doPerc(mytotal);
  print("$myper %");

  var ans2 = doMulti(10, 10);
  print("Ans2 is $ans2");
}

doSum(a, b, c) {
  var d = a + b + c;
  return d;
}

doPerc(e) {
  var aa = e / 300 * 100;
  return aa;
}
