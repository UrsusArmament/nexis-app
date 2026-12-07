import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/nexis/status_pill.dart';

void main() {
  (NexisStatusLevel, String) status({
    bool connected = true,
    bool teamSetUp = true,
    bool firmwareOk = true,
    bool hasPosition = true,
    bool sharing = true,
    int teammates = 3,
    bool myLocationPublic = false,
    List<String> publicTeammates = const [],
    Duration? radioGpsQuiet,
  }) => nexisStatus(
    connected: connected,
    teamSetUp: teamSetUp,
    firmwareOk: firmwareOk,
    hasPosition: hasPosition,
    sharing: sharing,
    teammates: teammates,
    myLocationPublic: myLocationPublic,
    publicTeammates: publicTeammates,
    radioGpsQuiet: radioGpsQuiet,
  );

  test('red, yellow or green, with the first thing that is wrong', () {
    const red = NexisStatusLevel.error, yellow = NexisStatusLevel.warning;
    expect(status(), (NexisStatusLevel.ok, 'Everything is working'));
    expect(status(connected: false, teamSetUp: false), (red, 'No radio'));
    expect(status(teamSetUp: false), (red, 'No team'));
    expect(status(firmwareOk: false), (red, 'Update radio'));
    expect(status(sharing: false, hasPosition: false), (yellow, 'Not sharing'));
    expect(status(hasPosition: false), (yellow, 'No GPS'));
    expect(status(radioGpsQuiet: const Duration(minutes: 7)), (
      yellow,
      'Radio GPS silent 7 min',
    ));
    expect(status(teammates: 0), (yellow, 'No teammates heard'));
    expect(status(myLocationPublic: true), (yellow, 'Your location is public'));
    expect(status(publicTeammates: ['Bravo']), (
      yellow,
      'Bravo: location is public',
    ));
  });
}
