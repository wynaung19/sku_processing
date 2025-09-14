// used java arraylist (also found in processing) for circles Y positions which has more in control of each
ArrayList<Float> y = new ArrayList<Float>();

// prepare two different color sets for circles
int[] light = {#03A791, #81E7AF, #E9F5BE, #4ED7F1, #EC7FA9};
int[] dark = {#F7374F, #FF6500, #4F1C51, #3B1C32, #000B58};

// Manually set current one
boolean isDark = true;
int[] cur = dark;

// declare variabbles for images and fonts
PImage l_bg, d_bg, tIcon;
PFont font1, font2;

void setup() {
  size(600, 400);
  frameRate(30); // just for to down a bit 
  l_bg=loadImage("light.jpg");
  d_bg=loadImage("dark.jpg");
  font1 = createFont("Arial Bold", 20);
  font2 = createFont("Arial", 20);
  
  // place each circles at random Y positions
  for (int i = 0; i < width / 20; i++) {
    y.add(random(height));
  }
}

void draw() {
  // check current theme to display first
  if (isDark) {
    cur = light;
    tIcon = loadImage("li.png");
    image(d_bg, 0, 0, 600, 400);
  } else {
    cur = dark;
    tIcon = loadImage("di.png");
    image(l_bg, 0, 0, 600, 400);
  }
  // call functions that are needed
  circlesDisplay();
  btnDisplay();
  textDisplay();
}

void textDisplay() {
  // change text color depending on theme
  if (isDark) {
    fill(#DBFFFF);
  } else {
    fill(#052A5D);
  }
  textAlign(LEFT);
  textFont(font1);
  textSize(45);
  text("Processing Party", 50, 100);
  textFont(font2);
  textSize(20);
  
   // store all text ( except title) in array
  String[] text = {"Add : Sungkyul University", "Date : 31 Feb 2555", "Time : 21:55",
"PH : 010-59466172", "More info : Press(space)","", "> Press 'a' to apply form <"};
  int margin = 28;
  // display each text with margin (28, 28x2, 28x3, ...)
  for (int i = 0; i<text.length; i++) {
    text(text[i], 50, 150+ (margin * i));
  }
}

void btnDisplay() {
  // used resize to make smaller so that I can have a little bit of margin outide btn
  tIcon.resize(40, 40);
  image(tIcon, width-50, height-50);
}

void circlesDisplay() {
  noStroke();
  for (int i = 0; i < y.size(); i++) {
    float yPos = y.get(i);
    fill(cur[i % cur.length], 90);
    circle(i * 20 + 10, yPos, 10);
    y.set(i, yPos + 1);
    
    // when circle reaches to the end, it'll send back to start
    if (y.get(i) > height) {
      y.set(i, 0.0);
    }
  }
}

void keyPressed() {
  // manually listen to the key pressed and open respective link
  if (key == ' ') {
    link("https://wyn.onl/w");
  }
  if (key == 'a' || key == 'A') {
    link("https://waiyannaung.com/dm");
  }
}

void changeTheme() {
  // toggle to change theme
  isDark = !isDark;
}

void mousePressed() {
  // click listener for btn
  if (mouseX>(width-50) && mouseY>(height-50)) {
    changeTheme();
  }
}
