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
