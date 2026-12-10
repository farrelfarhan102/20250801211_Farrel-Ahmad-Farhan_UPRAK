class SavingEntry {
  final int id;
  final String goalTitle;
  final int depositAmount;
  final double latitude;
  final double longitude;

  /// true bila nominal berasal dari simulasi (id * 15000), bukan input user.
  final bool isSimulated;

  const SavingEntry({
    required this.id,
    required this.goalTitle,
    required this.depositAmount,
    this.latitude = 0.0,
    this.longitude = 0.0,
    this.isSimulated = false,
  });

  /// Dipakai untuk respons API (/posts) maupun data lokal (savings.json).
  /// Bila 'depositAmount' tidak ada (data API), nominal = id * 15000 (simulasi).
  factory SavingEntry.fromJson(Map<String, dynamic> json) {
    final id = (json['id'] as num).toInt();
    final hasAmount = json['depositAmount'] != null;
    return SavingEntry(
      id: id,
      goalTitle: (json['title'] ?? json['goalTitle'] ?? '').toString(),
      depositAmount:
          hasAmount ? (json['depositAmount'] as num).toInt() : id * 15000,
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
      isSimulated: (json['isSimulated'] as bool?) ?? !hasAmount,
    );
  }

  /// Format penyimpanan lokal.
  Map<String, dynamic> toJson() => {
        'id': id,
        'title': goalTitle,
        'depositAmount': depositAmount,
        'latitude': latitude,
        'longitude': longitude,
        'isSimulated': isSimulated,
      };

  /// Body HTTP POST sesuai contoh soal.
  Map<String, dynamic> toPostJson({int userId = 1}) => {
        'title': goalTitle,
        'depositAmount': depositAmount,
        'latitude': latitude,
        'longitude': longitude,
        'userId': userId,
      };
}
