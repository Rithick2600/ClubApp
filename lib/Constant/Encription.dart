import 'package:encrypt/encrypt.dart';

class EncryptData{
//for AES Algorithms

  static Encrypted? encrypted;
  static var decrypted;


  String encryptAES(plainText){
   final key = Key.fromUtf8('6000011904505020');
   final iv = IV.fromLength(16);
   final encrypter = Encrypter(AES(key,mode: AESMode.ecb,padding: 'PKCS7'));
    encrypted = encrypter.encrypt(plainText, iv: iv);
   print("Encrypted: ${encrypted!.base64}");

  return  encrypted!.base64.toString();
 }

 String  decryptAES(plainText){
    final key = Key.fromUtf8('6000011904505020');
    final iv = IV.fromLength(16);
    final encrypter = Encrypter(AES(key,mode: AESMode.ecb,padding: 'PKCS7'));
  String  decrypted = encrypter.decrypt(encrypted!, iv: iv);
    print("Decrypted: $decrypted");

    return decrypted.toString();
  }
}