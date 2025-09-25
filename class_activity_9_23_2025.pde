Face faces[];
color[] colors = {
  color(250, 200, 150),
  color(225, 175, 250),
  color(200, 150, 225),
  color(175, 250, 200),
  color(150, 225, 175),
};
String[] moods = {"happy", "sad", "surprised", "bored", "angry"};

void setup() {
  size(800,600);
  faces = new Face[12];
  int i = 0;
  float x;
  float y;
  
  for (int row = 0; row < 3; row++) {
    for (int column = 0; column < 4; column++) {
      x = 150 + column *150;
      y = 150 + row * 150;
      faces[i] = new Face(x, y, 80, moods[int(random(5))]);
      faces[i].setColor(colors[int(random(5))]);
      i++;
    }
  }
}

void draw() {
  background(230, 250, 200);  
  textAlign(CENTER);
  textSize(32);
  fill(0);
  text("Face Gallery", 400, 50);
  
  for (Face f : faces){
    f.display();
  }
  
//  for (int i = 0; i < moods.length; i ++) {
//    moods[i].setMood();
//    moods[i].setColor();
//    moods[i].display();
//  }
}
