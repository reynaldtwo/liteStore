import 'package:nubiqta/app/app.dart';
import 'package:nubiqta/bootstrap.dart';

Future<void> main() async {
  await bootstrap(() => const App());
}
