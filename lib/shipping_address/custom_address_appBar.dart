import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AddressAppBar extends StatelessWidget {
  const AddressAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor,
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(18)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
    
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () {},
                icon: SvgPicture.asset('assets/icons/Vector.svg'),
                color: Color(0xFFFAF9F6),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 120),
                child: Text(
                  "Shipping Address",
    
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    color: Color(0xFFFAF9F6),
                  ),
                ),
              ),
            ],
          ),
          Divider(color: Colors.white),
    
          Padding(
            padding: const EdgeInsets.only(
              left: 12,
              bottom: 8,
              right: 12,
            ),
            child: Text(
              'To ensure successful customs clearance, Please enter\n your real data.',
              style: Theme.of(
                context,
              ).textTheme.titleSmall!.copyWith(color: Color(0xFFFAF9F6)),
            ),
          ),
        ],
      ),
    );
  }
}

