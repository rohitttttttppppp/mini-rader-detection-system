import processing.serial.*;

Serial myPort;

String angle="";
String distance="";
String data="";

float pixsDistance;

int iAngle, iDistance;
int index1=0;

void setup() {

  size(1200,700);

  smooth();

  myPort = new Serial(this,"COM6",9600);

  myPort.bufferUntil('.');
}

void draw() {

  // Fading radar effect
  fill(0,4);
  noStroke();
  rect(0,0,width,height);

  drawRadar();
  drawObject();
  drawLine();
}

void serialEvent(Serial myPort) {

  data = myPort.readStringUntil('.');

  if(data != null) {

    data = trim(data);

    data = data.substring(0,data.length()-1);

    index1 = data.indexOf(",");

    if(index1 > 0) {

      angle = data.substring(0,index1);
      distance = data.substring(index1+1);

      iAngle = int(angle);
      iDistance = int(distance);
    }
  }
}

void drawRadar() {

  pushMatrix();

  translate(width/2,height-height*0.074);

  noFill();

  stroke(0,255,0);
  strokeWeight(2);

  arc(0,0,1000,1000,PI,TWO_PI);
  arc(0,0,750,750,PI,TWO_PI);
  arc(0,0,500,500,PI,TWO_PI);
  arc(0,0,250,250,PI,TWO_PI);

  line(-500,0,500,0);

  popMatrix();
}

void drawLine() {

  pushMatrix();

  translate(width/2,height-height*0.074);

  stroke(0,255,0);

  strokeWeight(6);

  line(
    0,
    0,
    500*cos(radians(iAngle)),
    -500*sin(radians(iAngle))
  );

  popMatrix();
}

void drawObject() {

  pushMatrix();

  translate(width/2,height-height*0.074);

  pixsDistance = iDistance * 4;

  // IMPORTANT CONDITION
  if(iDistance > 0 && iDistance < 40) {

    stroke(255,0,0);

    strokeWeight(10);

    line(
      pixsDistance*cos(radians(iAngle)),
      -pixsDistance*sin(radians(iAngle)),
      500*cos(radians(iAngle)),
      -500*sin(radians(iAngle))
    );
  }

  popMatrix();
}
