
class Movie {
  String title;
  String studio;
  String rating;

  Movie(this.title, this.studio, this.rating);

  Movie.defaultRating(this.title, this.studio) : rating = "PG";

  static List<Movie> getPG(List<Movie> movies) {
    List<Movie> result = [];

    for (int i = 0; i < movies.length; i++) {
      if (movies[i].rating.contains("PG")) {
        result.add(movies[i]);
      }
    }

    return result;
  }
}

void main() {
  Movie m1 = Movie("Casino Royale", "Eon Productions", "PG13");
  Movie m2 = Movie.defaultRating("Frozen", "Disney");
  Movie m3 = Movie("Joker", "Warner Bros", "R");

  print(m1.title);
  print(m1.studio);
  print(m1.rating);

  List<Movie> movies = [m1, m2, m3];

  List<Movie> pgMovies = Movie.getPG(movies);

  print("PG Movies:");

  for (int i = 0; i < pgMovies.length; i++) {
    print(pgMovies[i].title);
  }
}