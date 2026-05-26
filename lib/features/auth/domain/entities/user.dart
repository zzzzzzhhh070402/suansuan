class User {
  final String id;
  final String phone;
  final String? nickname;
  final String? avatar;
  final bool isPremium;
  final DateTime? premiumExpiresAt;

  const User({
    required this.id,
    required this.phone,
    this.nickname,
    this.avatar,
    this.isPremium = false,
    this.premiumExpiresAt,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json['id'] as String? ?? '',
        phone: json['phone'] as String? ?? '',
        nickname: json['nickname'] as String?,
        avatar: json['avatar'] as String?,
        isPremium: json['isPremium'] as bool? ?? false,
        premiumExpiresAt: json['premiumExpiresAt'] != null
            ? DateTime.tryParse(json['premiumExpiresAt'] as String)
            : null,
      );
}
