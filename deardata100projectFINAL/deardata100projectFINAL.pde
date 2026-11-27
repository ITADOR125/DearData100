import java.util.ArrayList;

ArrayList<WaitObservation> observations = new ArrayList<WaitObservation>();

int columns = 10;
float startX = 100;
float startY = 170;
float spacingX = 140;
float spacingY = 70;

void setup() {
  size(1500, 1050);
  smooth();

  Table table = loadTable("observations.csv", "header");

  if (table == null) {
    println("Could not load observations.csv. Put it in the sketch's data folder.");
    exit();
    return;
  }

  for (int i = 0; i < table.getRowCount(); i++) {
    observations.add(new WaitObservation(table.getRow(i)));
  }

  println("Loaded " + observations.size() + " observations.");

  if (observations.size() != 100) {
    println("The activity needs 100 observations. Check the CSV file.");
  }

  noLoop();
}

void draw() {
  background(246, 243, 236);
  drawHeader();
  drawObservations();
  drawLegend();
}

void drawHeader() {
  fill(30);
  textSize(28);
  textAlign(LEFT, TOP);
  text("MOMENTS OF WAITING — " + observations.size() + " OBSERVATIONS", 60, 35);

  fill(90);
  textSize(14);
  text("Each mark is one wait. Compare its duration, frustration, place, reason and coping action.", 60, 77);

  stroke(180);
  strokeWeight(1.5);
  line(60, 112, width - 60, 112);
}

void drawObservations() {
  for (int i = 0; i < observations.size(); i++) {
    int col = i % columns;
    int row = i / columns;
    float x = startX + col * spacingX;
    float y = startY + row * spacingY;

    observations.get(i).display(x, y);
  }
}

color getFrustrationColor(int level) {
  if (level <= 1) return color(60, 150, 190);
  if (level == 2) return color(85, 160, 115);
  if (level == 3) return color(225, 175, 60);
  if (level == 4) return color(225, 115, 55);
  return color(195, 55, 55);
}

void drawLocationSymbol(float x, float y, String location, color symbolColor) {
  String place = location.toLowerCase();

  fill(symbolColor);
  stroke(30);
  strokeWeight(1.5);

  if (place.equals("home")) {
    ellipse(x, y, 20, 20);
  } else if (place.equals("uni")) {
    rectMode(CENTER);
    rect(x, y, 18, 18);
  } else if (place.contains("bus") || place.contains("train") || place.equals("street")) {
    triangle(x, y - 10, x - 9, y + 8, x + 9, y + 8);
  } else {
    beginShape();
    vertex(x, y - 10);
    vertex(x + 10, y);
    vertex(x, y + 10);
    vertex(x - 10, y);
    endShape(CLOSE);
  }
}

void drawWaitReasonSymbol(float x, float y, String reason) {
  String r = reason.toLowerCase();

  stroke(30);
  strokeWeight(1.5);
  noFill();

  if (r.contains("game") || r.contains("code") || r.contains("compile") ||
      r.contains("discord") || r.contains("netflix") || r.contains("steam") ||
      r.contains("load") || r.contains("push") || r.contains("update") ||
      r.contains("computer") || r.contains("laptop") || r.contains("phone") ||
      r.contains("processing") || r.contains("youtube") || r.contains("video") ||
      r.contains("website") || r.contains("server") || r.contains("battery") ||
      r.contains("install") || r.contains("export") || r.contains("upload") ||
      r.contains("java") || r.contains("screen")) {
    line(x - 4, y - 4, x + 4, y + 4);
    line(x + 4, y - 4, x - 4, y + 4);
  } else if (r.contains("bus") || r.contains("train") || r.contains("traffic") ||
             r.contains("uber") || r.contains("pedestrian") || r.contains("crossing") ||
             r.contains("elevator")) {
    line(x - 5, y - 2, x + 5, y - 2);
    line(x - 5, y + 2, x + 5, y + 2);
  } else if (r.contains("chicken") || r.contains("tea") || r.contains("coffee") ||
             r.contains("food") || r.contains("oven") || r.contains("boil") ||
             r.contains("microwave") || r.contains("pizza") || r.contains("rice") ||
             r.contains("takeaway") || r.contains("kettle") || r.contains("lunch") ||
             r.contains("order") || r.contains("vending")) {
    pushMatrix();
    translate(x, y);
    rotate(QUARTER_PI);
    rectMode(CENTER);
    rect(0, 0, 6, 6);
    popMatrix();
  } else {
    fill(30);
    ellipse(x, y, 4, 4);
  }
}

void drawLegend() {
  float y1 = 912;
  float y2 = 970;

  stroke(180);
  strokeWeight(1.5);
  line(60, 875, width - 60, 875);

  fill(30);
  textSize(12);
  textAlign(LEFT, CENTER);
  text("KEY", 60, y1);

  text("Frustration", 105, y1);
  for (int level = 1; level <= 5; level++) {
    float x = 185 + (level - 1) * 28;

    fill(getFrustrationColor(level));
    stroke(30);
    strokeWeight(1);
    rectMode(CORNER);
    rect(x, y1 - 7, 14, 14, 2);

    fill(50);
    text(str(level), x + 17, y1);
  }

  fill(30);
  text("Place", 355, y1);

  drawLocationSymbol(405, y1, "Home", color(200));
  fill(50);
  text("Home", 420, y1);

  drawLocationSymbol(475, y1, "Uni", color(200));
  text("Uni", 490, y1);

  drawLocationSymbol(535, y1, "Bus Stop", color(200));
  text("Transit", 550, y1);

  drawLocationSymbol(625, y1, "Cafe", color(200));
  text("Other", 640, y1);

  fill(30);
  text("Wait reason", 710, y1);

  drawWaitReasonSymbol(805, y1, "Code Compiling");
  fill(50);
  text("Tech", 817, y1);

  drawWaitReasonSymbol(865, y1, "Bus Arrival");
  text("Transit", 877, y1);

  drawWaitReasonSymbol(945, y1, "Tea Order");
  text("Food", 957, y1);

  drawWaitReasonSymbol(1015, y1, "Routine");
  text("Routine", 1027, y1);

  fill(30);
  text("Height = duration (5–1500 sec)", 60, y2);
  text("Coping marker:", 365, y2);

  fill(30);
  noStroke();
  ellipse(470, y2, 6, 6);
  fill(50);
  text("Phone", 480, y2);

  noFill();
  stroke(30);
  strokeWeight(1.5);
  ellipse(550, y2, 13, 13);
  fill(50);
  noStroke();
  text("Social/music", 562, y2);

  stroke(30);
  strokeWeight(2);
  line(675, y2, 691, y2);
  fill(50);
  noStroke();
  text("Screen/fidget", 700, y2);

  fill(30);
  text("Inner symbol = reason", 850, y2);
  text("One mark = one observation", 1080, y2);
}
