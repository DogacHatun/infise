import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:infise_apps/services/locator.dart';
import 'package:infise_apps/services/inchat_services/inchat_notifier.dart';

import 'package:infise_apps/utils/constants/colors.dart';

class SelectWidget extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isSelected;
  final Function(String newName) onSetRename;

  const SelectWidget({
    super.key,
    required this.text,
    required this.onPressed,
    required this.isSelected,
    required this.onSetRename,
  });

  @override
  State<SelectWidget> createState() => _SelectWidgetState();
}

class _SelectWidgetState extends State<SelectWidget> {
  late TextEditingController _editingController;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _editingController = TextEditingController(text: widget.text);
  }

  final InchatPageServices pageListProvider = locator<InchatPageServices>();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 3, bottom: 3),
      child: CupertinoButton(
        onPressed: () {
          widget.onPressed();
        },
        padding: EdgeInsets.zero,
        child: _isEditing ? _buildEditingWidget() : _buildNonEditingWidget(),
      ),
    );
  }

  Widget _buildNonEditingWidget() {
    return Container(
      width: 230,
      height: 40,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color:
            widget.isSelected ? AppColors.primarycolor1 : Colors.grey.shade400,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            widget.text,
            style: const TextStyle(
              color: CupertinoColors.white,
              fontFamily: "logofont",
              fontSize: 15,
            ),
          ),
          widget.isSelected
              ? PopupMenuButton(
                  splashRadius: 50,
                  padding: const EdgeInsets.only(bottom: 3),
                  icon: const Icon(
                    OctIcons.kebab_horizontal_16,
                    size: 20,
                    color: Colors.white,
                  ),
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'Düzenle',
                      child: Text('Düzenle'),
                    ),
                    const PopupMenuItem(value: 'Sil', child: Text('Sil'))
                  ],
                  onSelected: (newV) {
                    if (newV == 'Düzenle') {
                      _startEditing();
                    } else if (newV == 'Sil') {
                      pageListProvider.deleteChat();
                      debugPrint('Sil');
                    } else {
                      debugPrint('Bune aw');
                    }
                  },
                )
              : const SizedBox()
        ],
      ),
    );
  }

  Widget _buildEditingWidget() {
    return Container(
      width: 230,
      height: 40,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.primarycolor1,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: TextField(
              controller: _editingController,
              onSubmitted: (newValue) {
                _saveEditedName(newValue);
              },
              style: const TextStyle(
                color: CupertinoColors.white,
                fontFamily: "logofont",
                fontSize: 15,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _startEditing() {
    setState(() {
      _isEditing = true;
    });
  }

  void _saveEditedName(String a) {
    pageListProvider.currentPage.setName(a);
    setState(() {
      _isEditing = false;
    });
  }
}
