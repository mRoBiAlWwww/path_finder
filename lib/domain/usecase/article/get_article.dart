import 'package:path_finder/domain/entities/article/article.dart';
import 'package:path_finder/domain/repository/article/article.dart';

class ArticleUseCase {
  final ArticleRepository repository;

  ArticleUseCase(this.repository);

  List<Article> execute() {
    return repository.getAllCatatan();
  }
}
