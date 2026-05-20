void main() {
  List<String> sentences = [
    "this is a test this is",
    "hello hello world",
    "dart is fun fun fun"
  ];

  for (int i = 0; i < sentences.length; i++) {
    String line = sentences[i];

    List<String> words = line.split(' ');

    Map<String, int> frequencyMap = {};

    for (String word in words) {
      frequencyMap[word] = (frequencyMap[word] ?? 0) + 1;
    }

    int maxFrequency = frequencyMap.values.reduce((a, b) => a > b ? a : b);

    List<String> highestFrequencyWords = [];

    frequencyMap.forEach((word, count) {
      if (count == maxFrequency) {
        highestFrequencyWords.add(word);
      }
    });

    print(
        '$highestFrequencyWords (appears $maxFrequency time(s) in line #${i + 1})');
  }
}