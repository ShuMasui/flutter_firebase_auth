
// ログイン済みユーザーのユーザーデータ型
// Firebase Authenticationが持つUserデータには必要のない情報もあるため，必要な情報のみを二機出しているという意味でクラス分割した
class AppUser {
  final String? uid;
  final String? email;
  final String? profielPhotoUrl;

  AppUser({this.uid, this.email, this.profielPhotoUrl});

  AppUser copyWith({String? uid, String? email, String? profielPhotoUrl}) 
    => AppUser(
      uid: uid ?? this.uid, 
      email: email ?? this.email, 
      profielPhotoUrl: profielPhotoUrl ?? this.profielPhotoUrl
    );

}