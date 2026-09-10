class Hatalar {
  static String goster(String hataKodu) {
    switch (hataKodu) {
      case 'email-already-in-use':
        return "Bu email adresi zaten kullanımdadır.";
      case 'Null check operator used on a null value':
        return "Beklenmeyen bir hata oluştu, lütfen daha sonra tekrar deneyin";
      case 'invalid-email':
        return "Geçersiz email lütfen başka email deneyin.";
      case 'invalid-credential':
        return 'Yanlış kullanıcı bilgileri girildi, tekrar deneyiniz';
      default:
        return "Bir hata oluştu, lütfen tekrar deneyin ";
    }
  }
}
