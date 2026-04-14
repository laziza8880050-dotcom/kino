


class KinoModel {
    String id;
    String url;
    String primaryTitle;
    String originalTitle;
    String type;
    String? description;
    String? primaryImage;
    List<Thumbnail> thumbnails;
    String? trailer;
    String? contentRating;
    bool isAdult;
    DateTime? releaseDate;
    int startYear;
    int? endYear;
    int? runtimeMinutes;
    List<String>? genres;
    List<String>? interests;
    List<String>? countriesOfOrigin;
    List<String>? externalLinks;
    List<String>? spokenLanguages;
    List<String>? filmingLocations;
    List<ProductionCompany> productionCompanies;
    int? budget;
    int? grossWorldwide;
    double? averageRating;
    int? numVotes;
    int? metascore;

    KinoModel({
        required this.id,
        required this.url,
        required this.primaryTitle,
        required this.originalTitle,
        required this.type,
        required this.description,
        required this.primaryImage,
        required this.thumbnails,
        required this.trailer,
        required this.contentRating,
        required this.isAdult,
        required this.releaseDate,
        required this.startYear,
        required this.endYear,
        required this.runtimeMinutes,
        required this.genres,
        required this.interests,
        required this.countriesOfOrigin,
        required this.externalLinks,
        required this.spokenLanguages,
        required this.filmingLocations,
        required this.productionCompanies,
        required this.budget,
        required this.grossWorldwide,
        required this.averageRating,
        required this.numVotes,
        required this.metascore,
    });

    factory KinoModel.fromJson(Map<String, dynamic> json) => KinoModel(
        id: json["id"],
        url: json["url"],
        primaryTitle: json["primaryTitle"],
        originalTitle: json["originalTitle"],
        type: json["type"],
        description: json["description"],
        primaryImage: json["primaryImage"],
        thumbnails: List<Thumbnail>.from(json["thumbnails"].map((x) => Thumbnail.fromJson(x))),
        trailer: json["trailer"],
        contentRating: json["contentRating"],
        isAdult: json["isAdult"],
        releaseDate: json["releaseDate"] == null ? null : DateTime.parse(json["releaseDate"]),
        startYear: json["startYear"],
        endYear: json["endYear"],
        runtimeMinutes: json["runtimeMinutes"],
        genres: json["genres"] == null ? [] : List<String>.from(json["genres"]!.map((x) => x)),
        interests: json["interests"] == null ? [] : List<String>.from(json["interests"]!.map((x) => x)),
        countriesOfOrigin: json["countriesOfOrigin"] == null ? [] : List<String>.from(json["countriesOfOrigin"]!.map((x) => x)),
        externalLinks: json["externalLinks"] == null ? [] : List<String>.from(json["externalLinks"]!.map((x) => x)),
        spokenLanguages: json["spokenLanguages"] == null ? [] : List<String>.from(json["spokenLanguages"]!.map((x) => x)),
        filmingLocations: json["filmingLocations"] == null ? [] : List<String>.from(json["filmingLocations"]!.map((x) => x)),
        productionCompanies: List<ProductionCompany>.from(json["productionCompanies"].map((x) => ProductionCompany.fromJson(x))),
        budget: json["budget"],
        grossWorldwide: json["grossWorldwide"],
        averageRating: json["averageRating"]?.toDouble(),
        numVotes: json["numVotes"],
        metascore: json["metascore"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "url": url,
        "primaryTitle": primaryTitle,
        "originalTitle": originalTitle,
        "type": type,
        "description": description,
        "primaryImage": primaryImage,
        "thumbnails": List<dynamic>.from(thumbnails.map((x) => x.toJson())),
        "trailer": trailer,
        "contentRating": contentRating,
        "isAdult": isAdult,
        "releaseDate": "${releaseDate!.year.toString().padLeft(4, '0')}-${releaseDate!.month.toString().padLeft(2, '0')}-${releaseDate!.day.toString().padLeft(2, '0')}",
        "startYear": startYear,
        "endYear": endYear,
        "runtimeMinutes": runtimeMinutes,
        "genres": genres == null ? [] : List<dynamic>.from(genres!.map((x) => x)),
        "interests": interests == null ? [] : List<dynamic>.from(interests!.map((x) => x)),
        "countriesOfOrigin": countriesOfOrigin == null ? [] : List<dynamic>.from(countriesOfOrigin!.map((x) => x)),
        "externalLinks": externalLinks == null ? [] : List<dynamic>.from(externalLinks!.map((x) => x)),
        "spokenLanguages": spokenLanguages == null ? [] : List<dynamic>.from(spokenLanguages!.map((x) => x)),
        "filmingLocations": filmingLocations == null ? [] : List<dynamic>.from(filmingLocations!.map((x) => x)),
        "productionCompanies": List<dynamic>.from(productionCompanies.map((x) => x.toJson())),
        "budget": budget,
        "grossWorldwide": grossWorldwide,
        "averageRating": averageRating,
        "numVotes": numVotes,
        "metascore": metascore,
    };
}

class ProductionCompany {
    String id;
    String name;

    ProductionCompany({
        required this.id,
        required this.name,
    });

    factory ProductionCompany.fromJson(Map<String, dynamic> json) => ProductionCompany(
        id: json["id"],
        name: json["name"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
    };
}

class Thumbnail {
    String url;
    int width;
    int height;

    Thumbnail({
        required this.url,
        required this.width,
        required this.height,
    });

    factory Thumbnail.fromJson(Map<String, dynamic> json) => Thumbnail(
        url: json["url"],
        width: json["width"],
        height: json["height"],
    );

    Map<String, dynamic> toJson() => {
        "url": url,
        "width": width,
        "height": height,
    };
}
