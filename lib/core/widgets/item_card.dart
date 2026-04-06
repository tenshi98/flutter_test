import 'package:flutter/material.dart';
import './item_model.dart';
import '../../ui_config.dart';

class ItemCard extends StatelessWidget {
  final ItemModel item;
  final VoidCallback? onTap;

  const ItemCard({
    super.key,
    required this.item,
    this.onTap,
  });

  Color _statusBg(String type) {
    switch (type) {
      case '1':
        return UiConfig.badgePrimaryBg;
      case '2':
        return UiConfig.badgeSuccessBg;
      case '3':
        return UiConfig.badgeErrorBg;
      case '4':
        return UiConfig.badgeWarningBg;
      case '5':
        return UiConfig.badgeInfoBg;
      default:
        return UiConfig.badgePrimaryBg;
    }
  }

  Color _statusText(String type) {
    switch (type) {
      case '1':
        return UiConfig.badgePrimaryColor;
      case '2':
        return UiConfig.badgeSuccessColor;
      case '3':
        return UiConfig.badgeErrorColor;
      case '4':
        return UiConfig.badgeWarningColor;
      case '5':
        return UiConfig.badgeInfoColor;
      default:
        return UiConfig.badgePrimaryColor;
    }
  }

  Color _iconBg(String type) {
    switch (type) {
      case '1':
        return UiConfig.badgePrimaryColor;
      case '2':
        return UiConfig.badgeSuccessColor;
      case '3':
        return UiConfig.badgeErrorColor;
      case '4':
        return UiConfig.badgeWarningColor;
      case '5':
        return UiConfig.badgeInfoColor;
      default:
        return UiConfig.badgePrimaryColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      // 🔥 desactiva efectos visuales
      hoverColor: Colors.transparent,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: UiConfig.cardWidgetsBackground,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: UiConfig.cardWidgetsBorder.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// HEADER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  item.header,
                  style: const TextStyle(
                    color: UiConfig.cardWidgetsODS_header,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: _statusBg(item.status_type),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    item.status_text,
                    style: TextStyle(
                      color: _statusText(item.status_type),
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            /// TITLE
            Text(
              item.title,
              style: const TextStyle(
                color: UiConfig.cardWidgetsODS_title,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 14),

            /// USER
            Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: _iconBg(item.icon_type),
                  child: Icon(Icons.person, color: UiConfig.textWhite),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.subtittle,
                      style: const TextStyle(
                          color: UiConfig.cardWidgetsODS_subtittle,
                          fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.details,
                      style: const TextStyle(
                        color: UiConfig.cardWidgetsODS_details,
                        fontSize: 12,
                      ),
                    ),
                  ],
                )
              ],
            ),

            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 10),

            /// FOOTER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.calendar_today,
                        size: 16, color: UiConfig.cardWidgetsODS_footer_left),
                    const SizedBox(width: 6),
                    Text(
                      item.footer_left,
                      style: const TextStyle(
                          color: UiConfig.cardWidgetsODS_footer_left),
                    ),
                  ],
                ),
                Row(
                  children: [
                    const Icon(Icons.calendar_today,
                        size: 16, color: UiConfig.cardWidgetsODS_footer_right),
                    const SizedBox(width: 6),
                    Text(
                      item.footer_right,
                      style: const TextStyle(
                          color: UiConfig.cardWidgetsODS_footer_right),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
