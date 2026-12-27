class Solution {
  List<int> toggleLightBulbs(List<int> bulbs) {
    Map<int, int> frequency = {};
    for (int bulb in bulbs) {
      frequency[bulb] = (frequency[bulb] ?? 0) + 1;
    }
    List<int> result = [];
    frequency.forEach((bulb, count) {
      if (count % 2 != 0) {
        result.add(bulb);
      }
    });
    result.sort();
    return result;
  }
}

// Solution 2

class Solution2 {
  List<int> toggleLightBulbs(List<int> bulbs) {
    List<bool> isOn = List.filled(101, false);
    for (int bulb in bulbs) {
      isOn[bulb] = !isOn[bulb];
    }
    List<int> result = [];
    for (int i = 1; i <= 100; i++) {
      if (isOn[i]) {
        result.add(i);
      }
    }
    return result;
  }
}
