import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueAccent,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 25.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Weather Now',style: TextStyle(fontSize: 24.0, color: Colors.white),)
                ],
              ),
            ),
             SearchBox(),
           
          ]
        )
      )
    );

    
  }
}



class SearchBox extends StatefulWidget {
  const SearchBox({super.key});

  @override
  State<SearchBox> createState() => _SearchBoxState();
}

class _SearchBoxState extends State<SearchBox> {
  
  final TextEditingController searchController = TextEditingController();
  var location = "No value entered";
  

  void updateLocation(){ 
     setState(() {
       location = searchController.text ;
     
     });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 15.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(decoration:BoxDecoration(borderRadius: BorderRadius.circular(5.0) ), child: SearchBar(controller: searchController, hintText: 'Nigeria', trailing: [InkWell(onTap: () {
                updateLocation();
              }, child: Icon(Icons.search))])),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 120.0, vertical: 15.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text('$location'),
                ElevatedButton(onPressed: ()=>{}, child: Text('Refresh'))
              ],
            ),
          ),

           WeatherDisplayCard(importedLocation: location),
        ],
      ),
    );
  
  }

}


class WeatherDisplayCard extends StatefulWidget {
  final String importedLocation;
  const WeatherDisplayCard({ super.key, required this.importedLocation});
  
 
  @override
  State<WeatherDisplayCard> createState() => _WeatherDisplayCardState();
}

class _WeatherDisplayCardState extends State<WeatherDisplayCard> {
// final String importedLoocation = "";
final int temperature = 0;

void updateTemperature(){ 
     setState(() {
    //  temperature ++;
    print(temperature);
     });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 600.0, height: 350.0,
      child: Card(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(25.0),
              child: Column(              
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(widget.importedLocation,style: TextStyle(fontSize: 18, fontWeight:FontWeight.bold)),
                    ],
                  ),
                  SizedBox(height: 15.0,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Current Weather',style: TextStyle(fontSize: 10),),
                    ],
                  
                  ),
                      SizedBox(height: 50.0,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      
                       TextButton(onPressed: (){
                        updateTemperature();
                       }, child: Text('$temperature',style: TextStyle( fontSize: 80.0),),)
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Rain'),
                    ],
                  
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('HUMIDITY'),
                    ],
                  
                  ),
                    
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('55%'),
                    ],
                  
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}