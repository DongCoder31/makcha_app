import 'package:flutter/material.dart';

import '../../../../components/expansion_title_card.dart';
import 'item_content_card.dart';

class ItemExpansionTitleCardWidget extends StatelessWidget {
  const ItemExpansionTitleCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(4.0),
      child: ExpansionTileCard(
        title: Text('Car washing steps'),
        children: [
          ItemContentCard(),
          ItemContentCard(),
          ItemContentCard(),
          ItemContentCard(),
        ],
      ),
    );
  }
}
