import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/post_model.dart';

class ApiGridScreen extends StatefulWidget {
  @override
  _ApiGridScreenState createState() => _ApiGridScreenState();
}

class _ApiGridScreenState extends State<ApiGridScreen> {
  final ApiService _apiService = ApiService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("أخبار الكلية (API & GridView)"),
        backgroundColor: Colors.teal,
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () {
              // تجربة دالة POST
              _apiService.createPost("عنوان تجريبي", "محتوى تجريبي");
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("تم إرسال طلب POST (راجع الكونسول)")));
            },
          )
        ],
      ),
      body: FutureBuilder<List<Post>>(
        future: _apiService.fetchPosts(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            // استخدام GridView.builder كما في المحاضرة
            return GridView.builder(
              padding: EdgeInsets.all(10),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // عمودين
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                return Card(
                  color: Colors.teal[50],
                  elevation: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "${snapshot.data![index].id}",
                          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.teal),
                        ),
                        SizedBox(height: 5),
                        Text(
                          snapshot.data![index].title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 5),
                        Expanded(
                          child: Text(
                            snapshot.data![index].body,
                            maxLines: 4,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          } else if (snapshot.hasError) {
            return Center(child: Text("حدث خطأ: ${snapshot.error}"));
          }
          return Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}