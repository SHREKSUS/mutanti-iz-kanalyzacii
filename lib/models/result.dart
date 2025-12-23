// Model for medal counts
class Medals {
  final int gold;
  final int silver;
  final int bronze;
  final int excellence;

  Medals({
    required this.gold,
    required this.silver,
    required this.bronze,
    required this.excellence,
  });

  int get total => gold + silver + bronze + excellence;
}

// Model for the summary view (list of countries)
class Result {
  final int id;
  final String flag;
  final String name;
  final int ranking;
  final Medals medals;

  Result({
    required this.id,
    required this.flag,
    required this.name,
    required this.ranking,
    required this.medals,
  });

  factory Result.fromJson(Map<String, dynamic> json) {
    final goldCount = (json['gold'] as List?)?.length ?? 0;
    final silverCount = (json['silver'] as List?)?.length ?? 0;
    final bronzeCount = (json['bronze'] as List?)?.length ?? 0;
    final excellenceCount = (json['excellence'] as List?)?.length ?? 0;
    
    return Result(
      id: json['id'],
      flag: json['flag'],
      name: json['name'],
      ranking: json['ranking'] ?? 0,
      medals: Medals(
        gold: goldCount,
        silver: silverCount,
        bronze: bronzeCount,
        excellence: excellenceCount,
      ),
    );
  }

  // Convenience getters for backward compatibility
  int get gold => medals.gold;
  int get silver => medals.silver;
  int get bronze => medals.bronze;
  int get total => medals.total;
}

// Model for individual participants
class Participant {
  final String avatar;
  final String name;
  final String skill;

  Participant({
    required this.avatar,
    required this.name,
    required this.skill,
  });

  factory Participant.fromJson(Map<String, dynamic> json) {
    return Participant(
      avatar: json['avatar'] ?? '',
      name: json['name'] ?? '',
      skill: json['skill'] ?? '',
    );
  }
}

// Model for the detailed view (specific country with all participants)
class ResultDetail {
  final int id;
  final String flag;
  final String name;
  final List<Participant> gold;
  final List<Participant> silver;
  final List<Participant> bronze;

  ResultDetail({
    required this.id,
    required this.flag,
    required this.name,
    required this.gold,
    required this.silver,
    required this.bronze,
  });

  factory ResultDetail.fromJson(Map<String, dynamic> json) {
    List<Participant> parseParticipants(List<dynamic>? list) {
      if (list == null) return [];
      return list.map((p) => Participant.fromJson(p)).toList();
    }

    return ResultDetail(
      id: json['id'],
      flag: json['flag'],
      name: json['name'],
      gold: parseParticipants(json['gold'] as List<dynamic>?),
      silver: parseParticipants(json['silver'] as List<dynamic>?),
      bronze: parseParticipants(json['bronze'] as List<dynamic>?),
    );
  }

  int get totalMedals => gold.length + silver.length + bronze.length;
}