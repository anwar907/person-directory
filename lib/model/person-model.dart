// To parse this JSON data, do
//
//     final person = personFromJson(jsonString);

import 'dart:convert';

Person personFromJson(String str) => Person.fromJson(json.decode(str));

String personToJson(Person data) => json.encode(data.toJson());

class Person {
    final int? count;
    final String? next;
    final dynamic previous;
    final List<Result>? results;

    Person({
        this.count,
        this.next,
        this.previous,
        this.results,
    });

    factory Person.fromJson(Map<String, dynamic> json) => Person(
        count: json["count"],
        next: json["next"],
        previous: json["previous"],
        results: json["results"] == null ? [] : List<Result>.from(json["results"]!.map((x) => Result.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "count": count,
        "next": next,
        "previous": previous,
        "results": results == null ? [] : List<dynamic>.from(results!.map((x) => x.toJson())),
    };
}

class Result {
    final String? name;
    final String? height;
    final String? mass;
    final String? hairColor;
    final String? skinColor;
    final String? eyeColor;
    final String? birthYear;
    final Gender? gender;
    final String? homeworld;
    final List<String>? films;
    final List<String>? species;
    final List<String>? vehicles;
    final List<String>? starships;
    final DateTime? created;
    final DateTime? edited;
    final String? url;

    Result({
        this.name,
        this.height,
        this.mass,
        this.hairColor,
        this.skinColor,
        this.eyeColor,
        this.birthYear,
        this.gender,
        this.homeworld,
        this.films,
        this.species,
        this.vehicles,
        this.starships,
        this.created,
        this.edited,
        this.url,
    });

    factory Result.fromJson(Map<String, dynamic> json) => Result(
        name: json["name"],
        height: json["height"],
        mass: json["mass"],
        hairColor: json["hair_color"],
        skinColor: json["skin_color"],
        eyeColor: json["eye_color"],
        birthYear: json["birth_year"],
        gender: genderValues.map[json["gender"]]!,
        homeworld: json["homeworld"],
        films: json["films"] == null ? [] : List<String>.from(json["films"]!.map((x) => x)),
        species: json["species"] == null ? [] : List<String>.from(json["species"]!.map((x) => x)),
        vehicles: json["vehicles"] == null ? [] : List<String>.from(json["vehicles"]!.map((x) => x)),
        starships: json["starships"] == null ? [] : List<String>.from(json["starships"]!.map((x) => x)),
        created: json["created"] == null ? null : DateTime.parse(json["created"]),
        edited: json["edited"] == null ? null : DateTime.parse(json["edited"]),
        url: json["url"],
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "height": height,
        "mass": mass,
        "hair_color": hairColor,
        "skin_color": skinColor,
        "eye_color": eyeColor,
        "birth_year": birthYear,
        "gender": genderValues.reverse[gender],
        "homeworld": homeworld,
        "films": films == null ? [] : List<dynamic>.from(films!.map((x) => x)),
        "species": species == null ? [] : List<dynamic>.from(species!.map((x) => x)),
        "vehicles": vehicles == null ? [] : List<dynamic>.from(vehicles!.map((x) => x)),
        "starships": starships == null ? [] : List<dynamic>.from(starships!.map((x) => x)),
        "created": created?.toIso8601String(),
        "edited": edited?.toIso8601String(),
        "url": url,
    };
}

enum Gender {
    FEMALE,
    MALE,
    N_A
}

final genderValues = EnumValues({
    "female": Gender.FEMALE,
    "male": Gender.MALE,
    "n/a": Gender.N_A
});

class EnumValues<T> {
    Map<String, T> map;
    late Map<T, String> reverseMap;

    EnumValues(this.map);

    Map<T, String> get reverse {
            reverseMap = map.map((k, v) => MapEntry(v, k));
            return reverseMap;
    }
}
