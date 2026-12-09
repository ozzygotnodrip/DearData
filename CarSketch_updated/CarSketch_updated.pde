
String[] lines;

String[] dates;
String[] times;
String[] brands;
String[] models;
String[] colours;
int[] rarities;
int[] ratings;

int carCount = 0;
int[] carOrder;

float scrollX = 0;

int parkingColumns = 25;
int spaceWidth = 90; // Space for each parking spot horizontally
int spaceDepth = 75; // Space for each parking spot vertically

int roadWidth = 90;
int lotWidth = 2430;


int firstTopY = 40;
int firstBottomY = 220;
int secondTopY = 330;
int secondBottomY = 510;

int hoveredCar = -1;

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

  // Split the data into separate arrays
  for (int i = 0; i < lines.length; i++) {
    String[] data = split(lines[i], ',');

    dates[i] = data[0];
    times[i] = data[1];
    brands[i] = data[2];
    models[i] = data[3];
    colours[i] = data[4];
    rarities[i] = int(data[5]);
    ratings[i] = int(data[6]);

    carCount++;
  }

  // Put the cars in order of rarity
  carOrder = new int[carCount];

  for (int i = 0; i < carCount; i++) {
    carOrder[i] = i;
  }

  // Bubble sort cars in ascending rarity order
  for (int i = 0; i < carCount - 1; i++) {
    for (int j = 0; j < carCount - 1 - i; j++) {

      if (rarities[carOrder[j]] > rarities[carOrder[j + 1]]) {
        int temp = carOrder[j];
        carOrder[j] = carOrder[j + 1];
        carOrder[j + 1] = temp;
      }
    }
  }
}

void draw() {
  background(100);
  hoveredCar = -1;

  pushMatrix();
  translate(-scrollX, 0);

  // Roads and car park
  noStroke();
  fill(65);
  rect(0, 0, lotWidth, height);

  fill(75);
  
  // Horizontal top and bottom roads
  rect(roadWidth, firstTopY + spaceDepth, parkingColumns * spaceWidth, 90);
  rect(roadWidth, secondTopY + spaceDepth, parkingColumns * spaceWidth, 90);

  // Vertical first and second roads
  rect(0, firstTopY + spaceDepth, roadWidth, secondTopY - firstTopY + 90);
  rect(lotWidth - roadWidth, firstTopY + spaceDepth, roadWidth, secondTopY - firstTopY+ 90);

  // Parking spaces
  drawParkingRow(firstTopY, 0);
  drawParkingRow(firstBottomY, 1);
  drawParkingRow(secondTopY, 2);
  drawParkingRow(secondBottomY, 3);

  // Road markings
  drawHorizontalRoad(firstTopY + spaceDepth + 45);
  drawHorizontalRoad(secondTopY + spaceDepth + 45);
  drawVerticalRoad(roadWidth / 2);
  drawVerticalRoad(lotWidth - roadWidth / 2);

  popMatrix();

  if (hoveredCar != -1) {
    drawCarDetails(hoveredCar);
  }

  fill(255);
  textSize(12);
  stroke(0);
  strokeWeight(3);
  text("Mouse wheel to scroll", 10, 20);
  text("Total parking spaces: " + carCount, 10, 40);
}

void drawParkingRow(int y, int row) {
  int startX = roadWidth;

  stroke(255, 220, 0);
  strokeWeight(2);
  // Checks if number of rows is even
  if (row % 2 == 0) {
    line(startX, y, lotWidth - roadWidth, y);
     // If rows is not even
  } else {
    line(startX, y + spaceDepth, lotWidth - roadWidth, y + spaceDepth);
  }

  // Draw vertical parking spot lines
  for (int i = 0; i <= parkingColumns; i++) {
    line(startX + i * spaceWidth, y, startX + i * spaceWidth, y + spaceDepth);
  }

   // Add the cars to the spaces
  for (int col = 0; col < parkingColumns; col++) {
    int slot = row * parkingColumns + col;

    if (slot < carCount) {
      int carIndex = carOrder[slot];

      float carX = startX + col * spaceWidth + spaceWidth / 2;
      float carY = y + spaceDepth / 2;

      drawCar(carX, carY, carIndex);

      // Check if the mouse is over a car
      if (mouseX >= carX - scrollX - 24 &&
          mouseX <= carX - scrollX + 24 &&
          mouseY >= carY - 32 &&
          mouseY <= carY + 32) {
        hoveredCar = carIndex;
      }
    }
  }
}

// Draws the car itself 
void drawCar(float x, float y, int carIndex) {
  pushMatrix();
  translate(x, y); // Makes it so the x and y axis start at each cars center to make it easier to draw them

  stroke(20);
  strokeWeight(0);
  rectMode(CENTER);
  
  // Draws car wheels
  fill(0);
  rect(18, 18, 7, 17, 15);
  rect(18, -18, 7, 17, 15);
  rect(-18, 18, 7, 17, 15);
  rect(-18, -18, 7, 17, 15);
  
  // Draws car squares
  fill(getCarColour(colours[carIndex]));
  rect(0, 0, 35, 65, 5);

  rectMode(CORNER);
  popMatrix();
}

// Converts each car color from a text string to a processing color type
color getCarColour(String carColour) {
  String c = carColour.toLowerCase();

  if (c.contains("red")) return color(200, 35, 35);
  if (c.contains("blue")) return color(35, 90, 190);
  if (c.contains("black")) return color(30);
  if (c.contains("white")) return color(235);
  if (c.contains("silver")) return color(170, 175, 185);
  if (c.contains("grey") || c.contains("gray")) return color(115, 120, 125);
  if (c.contains("green")) return color(35, 125, 65);
  if (c.contains("yellow")) return color(230, 200, 30);
  if (c.contains("orange")) return color(230, 110, 25);

  return color(140);
}

// Doisplay all the cars details when hovering over each with the mouse pointer
void drawCarDetails(int i) {
  float boxWidth = 265;
  float boxHeight = 185;

  float boxX = mouseX + 18;
  float boxY = mouseY + 18;

  // Flips detail box direction x and y coordinate to fit in the screen
  if (boxX + boxWidth > width) boxX = mouseX - boxWidth - 18;
  if (boxY + boxHeight > height) boxY = mouseY - boxHeight - 18;

  noStroke();
  fill(25, 25, 30, 245);
  rect(boxX, boxY, boxWidth, boxHeight, 10);

  fill(getCarColour(colours[i]));
  rect(boxX, boxY, boxWidth, 38, 10, 10, 0, 0);

  textSize(15);
  textAlign(LEFT, CENTER);
  fill(0);
  text(brands[i] + " " + models[i], boxX + 11, boxY + 19);
  text(brands[i] + " " + models[i], boxX + 13, boxY + 19);
  text(brands[i] + " " + models[i], boxX + 12, boxY + 18);
  text(brands[i] + " " + models[i], boxX + 12, boxY + 20);
  fill(255);
  text(brands[i] + " " + models[i], boxX + 12, boxY + 19);

  textAlign(LEFT, TOP);
  textSize(12);
  fill(210);

  text("Date: " + dates[i], boxX + 12, boxY + 50);
  text("Time: " + times[i], boxX + 12, boxY + 72);
  text("Colour: " + colours[i], boxX + 12, boxY + 94);
  text("My rating: " + ratings[i] + "/10", boxX + 12, boxY + 138);
  text("Car " + (i + 1) + " of " + carCount, boxX + 12, boxY + 162);
  
  fill(#F7BE00);
  text("Rarity: " + rarities[i], boxX + 12, boxY + 116);

  textAlign(LEFT, BASELINE);
}

// Draw horizontal road markings
void drawHorizontalRoad(int y) {
  stroke(255);
  strokeWeight(2);

  for (int x = roadWidth + 20; x < lotWidth - roadWidth; x += 70) {
    line(x, y, x + 35, y);
  }

}

// Draw vertical road markings
void drawVerticalRoad(int x) {
  stroke(255);
  strokeWeight(2);

  for (int y = firstTopY + spaceDepth + 20;
       y < secondTopY + spaceDepth + 70; y += 70) {
    line(x, y, x, y + 35);
  }

}

void mouseWheel(processing.event.MouseEvent event) {
  scrollX += event.getCount() * 30;
  scrollX = constrain(scrollX, 0, lotWidth - width);
}
