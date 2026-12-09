class Button {
  int x;
  int y;
  int size;
  color c;

  Button (int bX, int bY, int bSize, color bC) {
    x = bX;
    y = bY;
    size = bSize;
    c = bC;
  }

  void render() {
    fill(c);
    square(x, y, size);
  }

  boolean isPressed(int bX, int bY, int bSize) {
    int top = bY - bSize/2;
    int bottom = bY + bSize/2;
    int left = bX - bSize/2;
    int right = bX + bSize/2;

    if (mousePressed == true && mouseY >= top && mouseY <= bottom
      && mouseX >= left && mouseX <= right) {
      return true;
    } else {
      return false;
    }
  }
}
