import "package:asu_schedule/i18n/app_localizations.dart";
import "package:asu_schedule/utils/date_format.dart";
import "package:material_ui/material_ui.dart";

class const CacheBanner({
  required final DateTime? savedAt,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final AppLocalizations i18n = AppLocalizations.of(context)!;

    final String message = savedAt == null
        ? i18n.cachedDataNoticeUnknown
        : i18n.cachedDataNotice(formatDateTime(savedAt!));

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colorScheme.secondaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        spacing: 12,
        children: <Widget>[
          Icon(
            Icons.cloud_off_outlined,
            color: colorScheme.onSecondaryContainer,
          ),
          Expanded(
            child: Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSecondaryContainer,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
