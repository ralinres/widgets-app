import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SnackbarScreen extends StatelessWidget {
  
  static const String name = 'snack_bar_screen';

  const SnackbarScreen({super.key});

  void showCustomSnackBar(BuildContext context){
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
         SnackBar(
           content: const Text('Hello World'),
           action: SnackBarAction(label: 'OK!', onPressed: () {},),
           duration: const Duration(seconds: 2),
          )
      );
  } 

  void openDialog(BuildContext context){
     showDialog(
       barrierDismissible: false,
       context: context, 
       builder: (context) => AlertDialog(
         title: Text('Are you sure?'),
         actions: [
           TextButton(
             onPressed: () => context.pop(),
             child: Text('Cancel')
          ),
           TextButton(
             onPressed: (){},
             child: Text('Accept')
          ),
         ],
         content: Text('Labore id proident culpa ut id magna esse. Amet proident officia reprehenderit occaecat cupidatat fugiat. Exercitation pariatur quis et enim do laborum. Ex ea ullamco Lorem sint fugiat duis dolor id ex nostrud deserunt ex quis. Dolor nulla veniam exercitation est.'),
       ),
       );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
         title: Text('SnackBar and Dialogs'),
       ),
       body: Center(
         child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
               FilledButton.tonal(onPressed: (){
                 showAboutDialog(
                  context: context,
                  children: [
                     const Text('Labore aute culpa ut proident ex deserunt deserunt eiusmod minim esse qui commodo dolor et. Sint aliquip velit elit eu duis sint mollit. Tempor fugiat cupidatat proident est dolor proident occaecat commodo deserunt eu culpa tempor ullamco nostrud. Do ut sunt laborum voluptate Lorem aute reprehenderit proident laborum laborum minim veniam esse anim.')
                  ]
                );
               },
               child: const Text("Licences used")
              ),
               FilledButton.tonal(onPressed: (){
                 return openDialog(context);
               },
               child: const Text("Show Dialog")
              ),
            ],
         ),
       ),
       floatingActionButton: FloatingActionButton.extended(
         label: Text("Show Snackbar"),
         icon: Icon(Icons.remove_red_eye),
         onPressed: () => showCustomSnackBar(context),
        ),
    );
  }
}