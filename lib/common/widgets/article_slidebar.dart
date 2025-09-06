import 'package:flutter/material.dart';
import 'package:path_finder/core/configs/theme/app_color.dart';
import 'package:path_finder/data/repository/article/article_repository_impl.dart';
import 'package:path_finder/domain/usecase/article/get_article.dart';
import 'package:path_finder/presentation/article/pages/detail_article.dart';

class ArticleSlideBar extends StatelessWidget {
  const ArticleSlideBar({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = ArticleRepositoryImpl();
    final getAllCatatan = ArticleUseCase(repository);

    final catatanList = getAllCatatan.execute();

    return Column(
      children: [
        const SizedBox(height: 40),
        const Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              "Artikel Terbaru",
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 25),
            ),
          ],
        ),
        SizedBox(
          height: 320,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(0, 10, 20, 80),
            itemCount: catatanList.length,
            itemBuilder: (context, index) {
              return SizedBox(
                height: 320,
                width: 160,
                child: Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Container(
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(catatanList[index].gambar),
                        fit: BoxFit
                            .cover, // supaya gambar auto zoom isi container
                        colorFilter: ColorFilter.mode(
                          Colors.black.withAlpha(77),
                          BlendMode.darken,
                        ),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Tanggal
                          Align(
                            alignment: Alignment.topLeft,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                catatanList[index].tanggal.toString(),
                                style: const TextStyle(
                                  fontSize: 8,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                          const Spacer(),
                          // Judul
                          Text(
                            catatanList[index].judul.toString(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              fontFamily: "PlusJakartaSans",
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 6),
                          // Nama orang
                          Text(
                            catatanList[index].namaOrang.toString(),
                            style: const TextStyle(fontSize: 6),
                          ),
                          const SizedBox(height: 10),
                          // Tombol Selengkapnya
                          Align(
                            alignment: Alignment.bottomRight,
                            child: InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => DetailArticlePage(
                                      detail: catatanList[index],
                                    ),
                                  ),
                                );
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primary,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Text(
                                  "Selengkapnya",
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
            separatorBuilder: (context, index) => const SizedBox(width: 10),
          ),
        ),
      ],
    );
  }
}
// class ArticleSlideBar extends StatelessWidget {
//   const ArticleSlideBar({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final repository = ArticleRepositoryImpl();
//     final getAllCatatan = ArticleUseCase(repository);

//     final catatanList = getAllCatatan.execute();

//     return Column(
//       children: [
//         SizedBox(height: 40),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: [
//             Text(
//               "Artikel Terbaru",
//               style: TextStyle(fontWeight: FontWeight.w700, fontSize: 25),
//             ),
//           ],
//         ),
//         SizedBox(
//           height: 320,
//           child: ListView.separated(
//             scrollDirection: Axis.horizontal,
//             padding: EdgeInsets.fromLTRB(0, 10, 20, 80),
//             itemCount: catatanList.length,
//             itemBuilder: (context, index) {
//               return SizedBox(
//                 height: 320,
//                 width: 160,
//                 child: Card(
//                   elevation: 4,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   clipBehavior: Clip.antiAlias,
//                   child: Container(
//                     decoration: BoxDecoration(
//                       image: DecorationImage(
//                         image: AssetImage(catatanList[index].gambar),
//                         fit: BoxFit.cover,
//                         colorFilter: ColorFilter.mode(
//                           Colors.black.withAlpha(77), // overlay gelap
//                           BlendMode.darken,
//                         ),
//                       ),
//                     ),
//                     child: Padding(
//                       padding: EdgeInsets.all(12),
//                       child: Padding(
//                         padding: const EdgeInsets.all(12),
//                         child: Row(
//                           children: [
//                             Expanded(
//                               flex: 2,
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Row(
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceAround,
//                                     children: [
//                                       Container(
//                                         padding: const EdgeInsets.symmetric(
//                                           horizontal: 8,
//                                           vertical: 4,
//                                         ),
//                                         decoration: BoxDecoration(
//                                           color: AppColors.primary,
//                                           borderRadius: BorderRadius.circular(
//                                             12,
//                                           ),
//                                         ),
//                                         child: Text(
//                                           catatanList[index].tanggal.toString(),
//                                           style: TextStyle(
//                                             fontSize: 8,
//                                             color: Colors.white,
//                                           ),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                   SizedBox(height: 50),
//                                   Column(
//                                     children: [
//                                       SizedBox(height: 6),
//                                       Text(
//                                         catatanList[index].judul.toString(),
//                                         style: TextStyle(
//                                           color: Colors.white,
//                                           fontSize: 15,
//                                           fontWeight: FontWeight.w700,
//                                           fontFamily: "PlusJakartaSans",
//                                         ),
//                                       ),
//                                       SizedBox(height: 6),
//                                       Text(
//                                         catatanList[index].namaOrang.toString(),
//                                         style: TextStyle(fontSize: 6),
//                                       ),
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             Expanded(
//                               flex: 1,
//                               child: Column(
//                                 mainAxisAlignment: MainAxisAlignment.end,
//                                 children: [
//                                   InkWell(
//                                     onTap: () {
//                                       Navigator.push(
//                                         context,
//                                         MaterialPageRoute(
//                                           builder: (_) => DetailArticlePage(
//                                             detail: catatanList[index],
//                                           ),
//                                         ),
//                                       );
//                                     },
//                                     child: Container(
//                                       padding: const EdgeInsets.symmetric(
//                                         horizontal: 8,
//                                         vertical: 4,
//                                       ),
//                                       decoration: BoxDecoration(
//                                         color: AppColors.primary,
//                                         borderRadius: BorderRadius.circular(12),
//                                       ),
//                                       child: const Text(
//                                         "Selengkapnya",
//                                         style: TextStyle(
//                                           fontSize: 10,
//                                           color: Colors.white,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               );
//             },
//             separatorBuilder: (context, index) => const SizedBox(width: 10),
//           ),
//         ),
//       ],
//     );
//   }
// }
