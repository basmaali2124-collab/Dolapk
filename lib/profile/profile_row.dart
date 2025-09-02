import 'package:flutter/material.dart';

class ProfileRow extends StatelessWidget {
  const ProfileRow({
    
    super.key,
     required this.leadIcon,
      required this.title,
       
  });
 final IconData leadIcon;
 final String title;

  @override
  Widget build(BuildContext context) {
    return Row(children: [
       Icon(leadIcon,color: Color(0xFF636363),),
       Padding(
         padding: const EdgeInsets.only(left: 8),
         child: Text(title,style: Theme.of(context).textTheme.titleSmall,),
       ),
       Spacer(),
       IconButton(onPressed: (){},icon: Icon(Icons.chevron_right_sharp,color: Color(0xFF636363)) ),]);
  }
}
