enum MessageEnum {
  text('textiiii'),
  image('image'),
  audio('audio'),
  video('video'),
  gif('gif');

  // Field to hold the string type
  final String type;

  // Constructor for the enum
  const MessageEnum(this.type);
}

extension ConvertMessage on String{
  
}