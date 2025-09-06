import 'dart:io';
import 'dart:math'  as math;

class AsciiLetter {
  List<String> lines= [];
  String toString() {
      String hello = "";
      for (String line in lines) {
        hello+="\\$line\\\n";
      }
      return hello;
  }
}

class LetterList {
  List<AsciiLetter> letters = [];
  String toString() {
    String hellos = "";
    for(int i = 0; i < letters.first.lines.length; i++) {
        //print(letters.first);
        String hello = "";
        for(AsciiLetter letter in letters) {
            try {
              hello += letter.lines[i] + " ";
            } catch(e) {
              print("Unhandled exception:\n$e\n$i letter: \"$letter\" hello: \"$hello \"hellos: \"$hellos\" letters: \"$letters\"");
            }
        }
        hellos+="$hello\n";
    }
    return hellos;
  } 
}

class FileStream {
  FileStream(this.fileAsList);
  final List fileAsList;
  int line = 0;
  String getLine() {
    line++;
    return fileAsList[line - 1];
  }
}

void main() {
    FileStream file = FileStream(File("data").readAsLinesSync());
    String ul = file.getLine();
    String ll = file.getLine();
    int L = int.parse(file.getLine());
    int H = int.parse(file.getLine());
    String T = file.getLine();
    Map<String, AsciiLetter> letters = {};
    int a = 0;
    while(a < ul.length) {
        letters[ul[a]] = AsciiLetter();
        a += 1;
    }
    a = 0;
    while(a < ll.length) {
        letters[ll[a]] = AsciiLetter();
        a += 1;
    }
    for (int i = 0; i < H; i++) {
        try {
        String ROW = file.getLine();
        int a = 0;
        while(a < ul.length) {
            letters[ul[a]]
            .lines.add(ROW.substring(
            (a*L)+a,
             ((a+1)*L)+a));
            a += 1;
        }
        a = 0;
        while(a < ll.length) {
            letters[ll[a]].lines.add(ROW.substring((a*L)+a, ((a+1)*L)+a));
            a += 1;
        }
        } catch(e, st) {
          
          print("Unhandled exception:\n$e\n$st\nx: $a\ny: $i");
          print("char: ${letters[ul[a]]}");
        }
    }
    LetterList lets = LetterList();
    for(String letter in T.split('')) {
      try {
        lets.letters.add(letters[letter] ?? letters["?"]);
      } catch(e) {
        print("Unhandled exception:\n$e\nchar: $letter");
      }
    }
    //try {
    File("result.art").writeAsString('$lets');
    //} catch(e) {
    //  print("Unhandled exception writing to result.art:\n$e");
    //}

    // Write an action using print()
    // To debug: stderr.writeln('Debug messages...');

}