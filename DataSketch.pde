
String[] lines;

String[] dates;
String[] times;
String[] brands;
String[] models;
String[] colours;
int[] rarities;
int[] ratings;

int carCount = 0;

void setup() {
  size(800, 600);

  lines = loadStrings("CarData.txt");

  dates = new String[lines.length];
  times = new String[lines.length];
  brands = new String[lines.length];
  models = new String[lines.length];
  colours = new String[lines.length];
  rarities = new int[lines.length];
  ratings = new int[lines.length];
  
  for (int i = 0; i < lines.length; i++){
  
    //println(lines[i]);
  
  }


  for (int i = 0; i < lines.length; i++) {
    
    println("point 1");

    String[] data = split(lines[i], ',');

    dates[i] = data[0];
    times[i] = data[1];
    brands[i] = data[2];
    models[i] = data[3];
    colours[i] = data[4];
    rarities[i] = int(data[5]);
    ratings[i] = int(data[6]);

    carCount++;
    println("point 2");
  }

  println("Cars loaded: " + carCount);
}

void draw() {
  background(30);

  for (int i = 0; i < carCount; i++) {
    //println("");
  }
}
