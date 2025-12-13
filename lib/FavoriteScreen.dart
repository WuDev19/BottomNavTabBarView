import 'package:bottomnavtabbarview/item_list_view.dart';
import 'package:flutter/material.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.green,
      child: Center(
        child: ElevatedButton.icon(
          onPressed: () {
            showModalBottomSheet(
              context: context,
              builder: (context) {
                //xu ly xung dot khi cuon khi ben trong co listview, ...
                return DraggableScrollableSheet(
                  //giống như bottom sheet behavior
                  builder:
                      (
                        BuildContext context,
                        ScrollController scrollController,
                      ) {
                        return ClipRRect(
                          borderRadius: BorderRadiusGeometry.vertical(
                            top: Radius.circular(20),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(10),
                            child: ListView.builder(
                              itemBuilder: (context, index) {
                                return ItemListView(
                                  onTap: (i) {
                                    print(i);
                                  },
                                  index: index,
                                );
                              },
                              scrollDirection: Axis.vertical,
                              itemCount: 100,
                              controller: scrollController,
                            ),
                          ),
                        );
                      },
                  expand: false,
                  //sheet vừa với content, nếu true thì hiện max luôn chiều cao
                  initialChildSize: 0.3,
                  // lúc mới mở thì cao bao nhiêu
                  minChildSize: 0.2,
                  // kéo min là bao nhiêu thì sẽ bị mất
                  maxChildSize: 0.8,
                  // kéo max là bao nhiêu (tỉ lệ so với màn hình)
                  snap: true,
                  //bật snap là khi thả tay sẽ tự scroll về mốc gần nhất
                  snapSizes: [0.3, 0.5, 0.6, 0.7],
                  //bao nhiêu kích cỡ cũng được, miễn là sắp xếp theo tăng dần và phải nằm giữa min và max child size
                  snapAnimationDuration: Duration(milliseconds: 200),
                  //thoi gian tự scroll về mốc gần nhất
                  shouldCloseOnMinExtent: false, //false: ngăn ko cho tự động mất khi đạt min
                );
              },
              isScrollControlled: true,
              //cho phep cuon
              barrierColor: Colors.greenAccent,
              //khi show bottom sheet thì màu background là gì
              sheetAnimationStyle: AnimationStyle(
                curve: Curves.bounceIn, //hiệu ứng khi mở
                duration: Duration(milliseconds: 500),
                reverseCurve: Curves.bounceOut, //hiệu ứng khi đóng
              )
            );
          },
          label: Text("Click me"),
        ),
      ),
    );
  }
}
