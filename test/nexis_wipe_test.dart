import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/nexis/wipe_files_io.dart';

void main() {
  test('only the app\'s own folder may be emptied', () {
    expect(
      nexisOwnFolder(r'C:\Users\a\AppData\Roaming\Ursus Works\NEXIS Mesh'),
      isTrue,
    );
    expect(
      nexisOwnFolder('/data/user/0/com.ursusworks.nexismesh/files'),
      isTrue,
    );
    expect(nexisOwnFolder(r'C:\Users\a\AppData\Roaming'), isFalse);
    expect(nexisOwnFolder('/home/a/Documents'), isFalse);
  });
}
