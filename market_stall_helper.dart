void main() {
  // Business information
  String ownerName = 'Ekai';
  String stallName = 'Ekai Fresh Tilapia';
  String town = 'Kalokol';
  String phoneNumber = 'not available';

  // Price and savings information
  int pricePerKg = 250;
  const int solarPanelCost = 12000;
  int weeklySavings = 1500;

  // Display the stall information
  printStallCard(
    owner: ownerName,
    stall: stallName,
    town: town,
    phone: phoneNumber,
  );

  // Display the price list from 1 kg to 12 kg
  print('\n===== TILAPIA PRICE LIST =====');

  for (int kg = 1; kg <= 12; kg++) {
    int total = calculateTotal(kg, pricePerKg);
    int finalPrice = applyDiscount(total, kg);

    print('$kg kg: KES $finalPrice');
  }

  // Calculate today's sales
  int kilogramsSold = 14;
  int salesTotal = calculateTotal(kilogramsSold, pricePerKg);
  int discountedSales = applyDiscount(salesTotal, kilogramsSold);

  print('\n===== TODAY\'S SALES =====');
  print('Kilograms sold: $kilogramsSold kg');
  print('Total before discount: KES $salesTotal');
  print('Total after discount: KES $discountedSales');
  print('Market advice: ${marketAdvice(discountedSales)}');

  // Calculate how many weeks are needed to buy a solar panel
  int savings = 0;
  int weeks = 0;

  while (savings < solarPanelCost) {
    savings += weeklySavings;
    weeks++;
  }

  print('\n===== SOLAR PANEL SAVINGS =====');
  print('Solar panel cost: KES $solarPanelCost');
  print('Weekly savings: KES $weeklySavings');
  print('Total savings: KES $savings');
  print('Weeks needed: $weeks weeks');
}

// Function 1: Display the business information
void printStallCard({
  required String owner,
  required String stall,
  required String town,
  String phone = 'Not available',
}) {
  print('===== MARKET STALL CARD =====');
  print('Owner: $owner');
  print('Stall: $stall');
  print('Town: $town');
  print('Phone: $phone');
}

// Function 2: Calculate the total price
int calculateTotal(int kg, int pricePerKg) {
  return kg * pricePerKg;
}

// Function 3: Apply a 10% discount for purchases of 10 kg or more
int applyDiscount(int total, int kg) {
  if (kg >= 10) {
    return total * 90 ~/ 100;
  } else {
    return total;
  }
}

// Function 4: Give advice based on daily sales
String marketAdvice(int total) {
  if (total >= 3000) {
    return 'Great day!';
  } else if (total >= 1500) {
    return 'Fair day.';
  } else {
    return 'Slow day. Try the evening crowd.';
  }
}
