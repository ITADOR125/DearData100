class WaitObservation {
  int id;
  int duration;
  int frustration;
  String location;
  String coping;
  String reason;

  WaitObservation(TableRow row) {
    id = row.getInt("id");
    duration = row.getInt("perceived_wait_sec");
    frustration = row.getInt("frustration_level");
    location = row.getString("location");
    coping = row.getString("coping_action");
    reason = row.getString("wait_reason");
  }

  void display(float x, float baselineY) {
    float stemHeight = map(constrain(duration, 5, 1500), 5, 1500, 12, 46);
    float symbolY = baselineY - stemHeight;
    color markColor = getFrustrationColor(frustration);

    stroke(markColor);
    strokeWeight(3.5);
    line(x, baselineY, x, symbolY);

    drawLocationSymbol(x, symbolY, location, markColor);
    drawWaitReasonSymbol(x, symbolY, reason);
    drawCopingMarker(x, symbolY, coping);

    fill(90);
    noStroke();
    textSize(9.5);
    textAlign(CENTER, TOP);
    text("#" + id, x, baselineY + 7);
  }

  void drawCopingMarker(float x, float y, String action) {
    String a = action.toLowerCase();
    float markerX = x + 13;
    float markerY = y - 11;

    stroke(30);
    strokeWeight(1.5);

    if (a.contains("phone") || a.contains("tiktok")) {
      fill(30);
      ellipse(markerX, markerY, 6, 6);
    } else if (a.contains("music") || a.contains("friend") || a.contains("people")) {
      noFill();
      ellipse(markerX, markerY, 13, 13);
    } else if (a.contains("screen") || a.contains("fidget") || a.contains("stream")) {
      line(markerX - 6, markerY, markerX + 6, markerY);
    }
  }
}
