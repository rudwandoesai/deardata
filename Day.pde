// One day of data. Every row of data.csv becomes one Day object,
// and each Day knows how to draw itself as a footprint. Declearation of fair ai use to help sort data
class Day {
  int number;      // 1 to 100
  String date;     // e.g. "25 Jul"
  String weekday;  // e.g. "Sat"
  int steps;       // steps walked that day
  float x, y;      // where the footprint sits on the page

  Day(int number, String date, String weekday, int steps) {
    this.number = number;
    this.date = date;
    this.weekday = weekday;
    this.steps = steps;

    // 10 footprints per row, like walking across the page
    int col = (number - 1) % 10;
    int row = (number - 1) / 10;
    x = 90 + col * 80;    // BIDMAS
    y = 150 + row * 78;  

    // Left foot slightly higher, right foot slightly lower, like a real trail
    if (isLeftFoot()) {
      y -= 10;
    } else {
      y += 10;
    }
  }

  boolean isLeftFoot() {
    return number % 2 == 1;
  }

  // Bigger footprint = more steps (square root so small days are still visible)
  float footSize(int maxSteps) {
    return map(sqrt(steps), 0, sqrt(maxSteps), 0.2, 1.0);     // shrinks gap and turns the day's steps into a foot size between 0.2 and 1.0, compared to my biggest day.
  }

  void display(int maxSteps) {
    float s = footSize(maxSteps);
    fill(colourFor(steps), 230);
     ellipse(x, y, 44 * s, 30 * s);
     ellipse(x - 30 * s, y, 26 * s, 22 * s);
     ellipse(x + 32 * s, y - 10 * s, 8 * s, 8 * s);
     ellipse(x + 32 * s, y, 8 * s, 8 * s);
     ellipse(x + 32 * s, y + 10 * s, 8 * s, 8 * s);
  }

  boolean isHovered(float mx, float my) {
    return dist(mx, my, x, y) < 30;
  }

  void showLabel() {
    String label = weekday + " " + date + ": " + nfc(steps) + " steps";   // glues them together, nfc for comma
    textSize(14);
    float w = textWidth(label) + 20;
    float bx = constrain(mouseX + 12, 10, width - w - 10);   //bx being a constraint
    float by = mouseY - 40;
    fill(30, 230);
    noStroke();
    rect(bx, by, w, 28, 6);
    fill(255);
    textAlign(LEFT, CENTER);
    text(label, bx + 10, by + 14);
  }
}
