class OrderedStream {
  int pointer = 0;
  List<String> data = [];
  OrderedStream(int n) {
    data = List.filled(n, "");
  }

  List<String> insert(int idKey, String value) {
    data[idKey - 1] = value;
    List<String> res = [];
    while (data[pointer].isNotEmpty) {
      res.add(data[pointer]);
      if (pointer + 1 < data.length) {
        pointer++;
      } else {
        break;
      }
    }
    return res;
  }
}

/**
 * Your OrderedStream object will be instantiated and called as such:
 * OrderedStream obj = OrderedStream(n);
 * List<String> param1 = obj.insert(idKey,value);
 */
