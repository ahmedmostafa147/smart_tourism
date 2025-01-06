String generatedChatId({
  required String uid1,
  required String uid2,
}) {
  List uids = [uid1, uid2];
  uids.sort();
  String ChatID = uids.fold("", (id, uid) => "$id$uid");
  return ChatID;
}

String formatMessageTime(DateTime messageTime) {
  DateTime now = DateTime.now();
  Duration difference = now.difference(messageTime);
  
  // اليوم نفسه
  if (messageTime.day == now.day && 
      messageTime.month == now.month && 
      messageTime.year == now.year) {
    return "${messageTime.hour.toString().padLeft(2, '0')}:${messageTime.minute.toString().padLeft(2, '0')}";
  }
  
  // البارحة
  if (messageTime.day == now.day - 1 && 
      messageTime.month == now.month && 
      messageTime.year == now.year) {
    return "الأمس";
  }
  
  // خلال الأسبوع الحالي
  if (difference.inDays < 7) {
    List<String> weekDays = [
      "الإثنين",
      "الثلاثاء",
      "الأربعاء",
      "الخميس",
      "الجمعة",
      "السبت",
      "الأحد"
    ];
    return weekDays[messageTime.weekday - 1];
  }
  
  // هذا العام
  if (messageTime.year == now.year) {
    return "${messageTime.day}/${messageTime.month}";
  }
  
  // السنوات السابقة
  return "${messageTime.day}/${messageTime.month}/${messageTime.year}";
}
