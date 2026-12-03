import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:tallee/core/enums.dart';
import 'package:tallee/services/shared_preferences_service.dart';

class SortProvider extends ChangeNotifier {
  ({SortValue value, SortDirection direction}) getSorting(Type view) =>
      SharedPreferencesService.getSorting(view);

  void setSorting(Type view, {SortValue? value, SortDirection? direction}) {
    final current = getSorting(view);
    SharedPreferencesService.setSorting(
      view,
      value: value ?? current.value,
      direction: direction ?? current.direction,
    );
    notifyListeners();
  }
}
