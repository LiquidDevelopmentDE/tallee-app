import 'package:material_ui/material_ui.dart';
import 'package:tallee/core/enums.dart';
import 'package:tallee/l10n/generated/app_localizations.dart';

extension SortItemExtension on SortValue {
  IconData get icon {
    switch (this) {
      case SortValue.date:
        return Icons.calendar_month;
      case SortValue.name:
        return Icons.abc;
    }
  }

  String toLocalizedString(BuildContext context) {
    final loc = AppLocalizations.of(context);
    switch (this) {
      case SortValue.date:
        return loc.creation_date;
      case SortValue.name:
        return loc.name;
    }
  }
}

extension SortDirectionExtension on SortDirection {
  IconData get icon {
    switch (this) {
      case SortDirection.ascending:
        return Icons.arrow_upward;
      case SortDirection.descending:
        return Icons.arrow_downward;
    }
  }

  String toLocalizedString(BuildContext context) {
    final loc = AppLocalizations.of(context);
    switch (this) {
      case SortDirection.ascending:
        return loc.ascending;
      case SortDirection.descending:
        return loc.descending;
    }
  }
}
