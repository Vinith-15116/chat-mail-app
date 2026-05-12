import 'models/contact.dart';
import 'models/message.dart';
import 'models/mail.dart';
import 'models/group.dart';

List<Contact> contacts = [
  Contact("Ravi", "9876543210", "ravi@gmail.com"),
  Contact("Anjali", "9123456780", "anjali@gmail.com"),
  Contact("Kiran", "9988776655", "kiran@gmail.com"),
  Contact("Sneha", "9012345678", "sneha@gmail.com"),
  Contact("Rahul", "9090909090", "rahul@gmail.com"),
  Contact("Priya", "8888888888", "priya@gmail.com"),
];

Map<String, List<Message>> chats = {};


List<Mail> sentMails = [];


String currentUserName = "";
String currentUserPhone = "";

List<Group> groups = [];