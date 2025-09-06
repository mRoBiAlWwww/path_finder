import 'package:path_finder/common/helper/dummy_article.dart';
import 'package:path_finder/domain/entities/article/article.dart';
import 'package:path_finder/domain/repository/article/article.dart';

class ArticleRepositoryImpl implements ArticleRepository {
  @override
  List<Article> getAllCatatan() {
    return dummyArticle;
  }
}
