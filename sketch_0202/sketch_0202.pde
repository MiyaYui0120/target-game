//発展課題２

PVector velocity;
PVector position;
PVector gravity;
PVector matoPos; //的の位置を追加
float theta;
float speed = 30; //初速

void setup(){
  size(500, 500);
  theta = radians(45);
  velocity = new PVector(0,0);
  position = new PVector(30, height - 50);
  //position = new PVector(taihoulX, taihoulY);
  gravity = new PVector(0, 0.98);
  spawnNewMato();
}

void draw() {
  background(126);

  //地面
  fill(0, 180, 0);//緑
  rect(0, height - 50, width, 50);//50の高さの地面

  //大砲
  stroke(0);//黒
  strokeWeight(10);
  float taihoulLength = 40;//40の長さの大砲
  float taihoulX = 30 + taihoulLength * cos(theta);//先端のｘ座標を計算
  float taihoulY = height - 50 - taihoulLength * sin(theta);//先端のｙ座標を計算
  line(30, height - 50, taihoulX, taihoulY);//支点から先端まで線を描画


  if (keyPressed){
    if (key == ' '){
      position = new PVector(taihoulX, taihoulY);//発射位置を大砲の先端にする
      velocity = new PVector(speed * cos(theta), -speed * sin(theta));
    } else if (keyCode == UP){ //↑で大砲の角度をあげる
      theta += radians(1);
    } else if (keyCode == DOWN){ //↓で大砲の角度を下げる
      theta -= radians(1);
    }
  }

  checkHitFloor();
  checkHitMato();//的に当たったか判定する
  velocity.add(gravity);
  position.add(velocity);

  fill(255);
  noStroke();
  ellipse(position.x, position.y, 20, 20);
  
  fill(255, 0, 0);
  ellipse(matoPos.x, matoPos.y, 20, 20);
}

//地面に当たったら跳ね返り
void checkHitFloor(){
  if (position.y > height - 50) {
    position.y = height - 50;
    velocity.y = -velocity.y * 0.8; // 跳ね返ると減衰させてボールみたいにする
  }
}

void checkHitMato() {
  float d = dist(position.x, position.y, matoPos.x, matoPos.y);
  if (d < (20 + 20) / 2) {
    spawnNewMato();//新しいのをだす
  }
}

// 的を右らへんにランダムにだす
void spawnNewMato() {
  float x = random(width * 0.6, width - 20);
  float y = random(50, height - 70); // 地面よりかは上
  matoPos = new PVector(x, y);
}
