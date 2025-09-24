import 'package:googleapis_auth/auth_io.dart';

class GetServiceKey {
  Future<String> getServiceKeyTokan() async {
    final scopes = [
      'https://www.googleapis.com/auth/userinfo.email',
      'https://www.googleapis.com/auth/firebase.database',
      'https://www.googleapis.com/auth/firebase.messaging',
    ];
    // this take from firebase cloud messaging from service account
    final client = await clientViaServiceAccount(
      ServiceAccountCredentials.fromJson({
        "type": "service_account",
        "project_id": "collegealertapp-6f902",
        "private_key_id": "49a69ca2660c979629fd475b385b0d17d764cbd8",
        "private_key":
            "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDtvbDTrOBYvpy8\nZRA+JkUk4WUHuFqaJWIc7QoT7CoCa/PrcQXPzetw5y9PHI7OEpFsIHwL8gj3CcvM\nrYonMgjsxB7UqU7/opeuAE6ko4aBB1DkE4VPFyms7LUXDn9Lb7J7KtcZM9COUq2S\nfW3ocO2Vp65qzPE7g4F4JJ2NWoZK1pTtULbZxGkCMqTiNOuWtdTsH4kVmXoSVeDq\naJcaBQHxPDhmcVmAEE/Y4V7JAjsGZdrcRKb/S1IehoYAMOnoHBgHfWdJzJuVecKH\nX00urEcFAxLHuDLF0rffJuCltrnN2ZJhFv8RQTGSCWDsWzoJ21LTWuaXvzmJiDFW\nH6BautfzAgMBAAECggEAHZEOST0CR7co+fsdqoUK61vGu0+PoQUOLyfBrZmc3eE8\nHCdZwC7NXaS6yv1zuygvAsIFe1zWBZcny+Q3Psmnt35qkSsfQoafk4nBPhOCOlDF\nHCBbX2sziSiFGwF4DlMtYMkCqEU75j9dC89imFpXCdopRGoJhEvGEcGIAJjmA69v\nx+n9bhkvw0D66FdksRYyH3meIBSqUGpH550pfa3BD65Ltrug4AIkIPcsvS4Z+kK4\nsc4HCyOsaUnbJnefAr/3OmEfC6Xn2xeWiclzH3qROEGrkqDOE1cw2QCPN6k0q+0t\nddVx0k+yDfNj2DmlKwdUb4RBlWaC7Ve5Fz6ZvZMdAQKBgQD4GtzpO5WEkDf9mnVl\nKMxGOoZ2FH1TXuh/qwbUgGaHE49NCBP9v7kg5x9WWDmcN8WdilM6zRUbSS9Ft3ei\naRe6+GDxyBnGve9oNwNDhf0ONSpk9otMN6lC1BotmEruCa+myEcJzq+CwgAFEFWg\nNGd2Cl7rXEJ5jrPEGkSekPz88wKBgQD1TmZhdTTRPYy3ahmrEZa5l93HTViyD4QM\nFcdFaIjc6Vkzo9zAGWKIkSJLpRm+wSkvR4YiRQDZOD1fNj8lR6zHppYb30ycPifh\nkMOow5iZ4yaYOsrZxGmu1HKhfOD1DKUgSQ1HizvIfCkGkHu33wRIXbtane+qY/+d\nxxIFQNV5AQKBgDO0lXld24km7SRC/lg4qmmwZLlTB9NKIjYJFIFQyQ05fFHXbyMg\nw5oh0JwUAt2Vme99Fl9Ywh9PnzRuSdZlBHcIsFtzEjwi9TPI0ztNPzGozs7/uoQF\nzZaJ0XLTHDqDdkHR10wp8NXVTF/BybZ7dVxaSPHP5mKi5L/noYlSOgcVAoGBAKUZ\n0ER1y0etAmGMEpyVqPle4lC6mSC22qv7mHP5qGvuzi+4cOIF89BwxkFdbJd7kEmW\n/Qthn/GTLZNAgn2H4R063LsDrp9WIidp9JZIlxOz040PvOmWjX6y1DgmQY4MpbK2\nGC734hPMpRwa8HnPqyU9mNSjieQHi8pYaqOIgGUBAoGBAPLYdWPMhj3hYxv1v3j6\nfamlwYteMB/ZXoA/TNDEzPx32agdbV/4VbU2pUOFlJN16Ei1gWOCRvfWb4WlVous\naWrxWW6WHQJ4WJsSGCpE4rYegqddpUbvzkcyXp8co4nXV5spHlncO2Yfy5w/GoSH\nim/5yfZhtNJ19vZz0fGOQpcA\n-----END PRIVATE KEY-----\n",
        "client_email":
            "firebase-adminsdk-fbsvc@collegealertapp-6f902.iam.gserviceaccount.com",
        "client_id": "106788084601756655120",
        "auth_uri": "https://accounts.google.com/o/oauth2/auth",
        "token_uri": "https://oauth2.googleapis.com/token",
        "auth_provider_x509_cert_url":
            "https://www.googleapis.com/oauth2/v1/certs",
        "client_x509_cert_url":
            "https://www.googleapis.com/robot/v1/metadata/x509/firebase-adminsdk-fbsvc%40collegealertapp-6f902.iam.gserviceaccount.com",
        "universe_domain": "googleapis.com",
      }),
      scopes,
    );
    final accessServerKey=client.credentials.accessToken.data;
    return accessServerKey;
  }
}
