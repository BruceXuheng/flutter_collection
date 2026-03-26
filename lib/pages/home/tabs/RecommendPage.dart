import 'package:flutter/material.dart';
import '../../services/network_service.dart';
import '../../services/network_exception.dart';

class RecommendPage extends StatefulWidget {
  const RecommendPage({super.key});

  @override
  State<RecommendPage> createState() => _RecommendPageState();
}

class _RecommendPageState extends State<RecommendPage> {
  void _alertDailog() async {
    var result = await showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text("提示信息"),
            content: Text("您的内容"),
            actions: [
              TextButton(
                  onPressed: () {
                    Navigator.of(context).pop("ok");
                    print("确定");
                  },
                  child: const Text("确定")),
              TextButton(
                  onPressed: () {
                    Navigator.of(context).pop("取消");
                    print("取消");
                  },
                  child: const Text("取消")),
            ],
          );
        });
    print("++++++++++++++++");
    print(result);
    print("++++++++++++++++");
    if (result != null) {
      // 处理结果
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("你输入的内容是: $result")),
      );
    }
  }

  void _simpleDialog() async {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return SimpleDialog(
            title: Text("选择语言:"),
            children: [
              SimpleDialogOption(
                onPressed: () {
                  // 返回1
                  Navigator.pop(context, 1);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: const Text('中文简体'),
                ),
              ),
              SimpleDialogOption(
                onPressed: () {
                  // 返回2
                  Navigator.pop(context, 2);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: const Text('美国英语'),
                ),
              ),
            ],
          );
        });
  }

  Future<void> showListDialog() async {
    int? index = await showDialog<int>(
      context: context,
      builder: (BuildContext context) {
        var child = Column(
          children: <Widget>[
            ListTile(title: Text("请选择")),
            Expanded(
                child: ListView.builder(
              itemCount: 30,
              itemBuilder: (BuildContext context, int index) {
                return ListTile(
                  title: Text("$index"),
                  onTap: () => Navigator.of(context).pop(index),
                );
              },
            )),
          ],
        );
        //使用AlertDialog会报错
        //return AlertDialog(content: child);
        return Dialog(child: child);
      },
    );
    if (index != null) {
      print("点击了：$index");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Wrap(
            children: [
              ElevatedButton(onPressed: _alertDailog, child: Text("AlertDaiLog")),
              ElevatedButton(onPressed: _simpleDialog, child: Text("SimpleDialog")),
              ElevatedButton(
                  onPressed: showListDialog, child: Text("showListDialog")),
              ElevatedButton(
                  onPressed: _loading ? null : request,
                  child: Text("发送网络")),
            ],
          ),
          // 显示加载状态
          if (_loading) const Padding(
            padding: EdgeInsets.all(16.0),
            child: CircularProgressIndicator(),
          ),
          // 显示错误信息
          if (_errorMessage != null) Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              _errorMessage!,
              style: const TextStyle(color: Colors.red),
            ),
          ),
          // 显示响应内容（只显示前200字符）
          if (_responseContent != null) Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                _responseContent!.length > 200 
                    ? '${_responseContent!.substring(0, 200)}...' 
                    : _responseContent!,
                style: const TextStyle(fontSize: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  bool _loading = false;
  String? _responseContent;
  String? _errorMessage;

  final NetworkService _networkService = NetworkService();

  request() async {
    setState(() {
      _loading = true;
      _errorMessage = null;
      _responseContent = null;
    });

    try {
      // 使用新的网络服务
      final content = await _networkService.get(
        "https://www.baidu.com",
      );
      setState(() {
        _responseContent = content;
      });
      print(content);
    } on NetworkException catch (e) {
      // 统一的异常处理
      setState(() {
        _errorMessage = e.message;
      });
      print('网络错误: ${e.message}');
    } catch (e) {
      setState(() {
        _errorMessage = '未知错误: $e';
      });
      print('未知错误: $e');
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }
}
