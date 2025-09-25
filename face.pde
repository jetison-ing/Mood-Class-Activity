class Face {
  float x, y;
  float size;
  color faceColor;
  String mood;
  
  //constructor
  Face(float x, float y, float size, String mood) {
    this.x = x;
    this.y = y;
    this.size = size;
    this.mood = mood;
  }
  
  void display() {
    stroke(0);
    strokeWeight(5);
    
    //face
    fill(faceColor);
    ellipse(x, y, size, size);
    
    //eyes & nose
    fill(0);
    ellipse(x-10, y-10, 10, 10);
    ellipse(x+10, y-10, 10, 10);
    ellipse(x, y+2, 10, 5);
    
    //mouth
    noFill();
    if (mood.equals ("happy")){
      arc(x, y+12, 30, 20, 0, PI);
    } else if (mood.equals ("sad")){
      arc(x, y+22, 30, 20, PI, TWO_PI);
    } else if (mood.equals ("surprised")){
      ellipse(x, y+20, 15, 15);
      line(x-15, y-25, x-5, y-30);
      line(x+15, y-25, x+5, y-30);
    } else if (mood.equals ("bored")){
      line(x-10, y+20, x+10, y+20);
    } else if (mood.equals ("angry")){
      line(x-15, y-20, x-5, y-15);
      line(x+15, y-20, x+5, y-15);
      arc(x, y+20, 20, 15, PI, TWO_PI);
    }
  }
  
    void setMood(String newMood) {
    this.mood = newMood;
  }
  
  void setColor(color newColor) {
    this.faceColor = newColor;
  }
}
