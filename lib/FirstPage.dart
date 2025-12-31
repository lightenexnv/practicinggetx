import 'dart:io';

import 'package:flutter/material.dart';
import 'package:statemanagementpractice/controllers/controller.dart';
import 'package:get/get.dart';

class TodoPage extends StatefulWidget {
  TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {

  OpacityChange opacitychange = Get.put(OpacityChange());
  imagePicker imagepicker = Get.put(imagePicker());

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: SafeArea(child:
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Obx(()=> Column(
                children: [
                  CircleAvatar(radius: 50,
                      backgroundImage: imagepicker.imagePath.isNotEmpty?FileImage(File(imagepicker.imagePath.toString())):null
                  ),
                  TextButton(onPressed: (){
                    imagepicker.getImage();
                  }, child: Text("PickImage"))
                ],
              )),
              Obx(() => Container(
                  height: 200,
                  width: 200,
                  color: Colors.red.withValues(alpha: opacitychange.opacity.value)
              ),
              ),
              Obx(() => Slider(value: opacitychange.opacity.value, onChanged: (value){
                opacitychange.setOpacity(value);
          
              }),),
              SizedBox(height: 100,),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Change Theme"),
                  Obx(() => Switch(value: opacitychange.notStatus.value, onChanged: (value){
                    opacitychange.setNotStatus(value);
                  }))
          
                ],),
              SizedBox(height: 50,),
              ListView.builder(
                shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: opacitychange.fruitList.length,
                  itemBuilder: (context,index){
                    return Card(
                      child: ListTile(
                        onTap: (){
                          if(opacitychange.favList.contains(opacitychange.fruitList[index].toString())){
                            opacitychange.removeFromFav(opacitychange.fruitList[index].toString());
                          }
                          else{
                            opacitychange.addToFav(opacitychange.fruitList[index].toString());
                          }
                        },
                        title: Text(opacitychange.fruitList[index].toString()),
                        trailing: Obx(() => Icon(Icons.favorite,
                          color: opacitychange.favList.contains(opacitychange.fruitList[index].toString())? Colors.red:Colors.black,),)
                      ),
                    );
                  }),
              SizedBox(height: 50,),
          
          
            ],
          ),
        ),
      ),)
    );
  }
}