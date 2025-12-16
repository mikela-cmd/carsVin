import 'package:cars_vin/model/CarModel.dart';
import 'package:dio/dio.dart';

class GetCarService{
  final dio = Dio();

  Future<Map<String, dynamic>> getCar(String vin) async {
    vin = vin.toUpperCase();
    
    try {
      final response = await dio.get("http://10.0.2.2:7777/api/getVinInfo?vin=$vin");
      
      CarModel car = CarModel.fromMap(response.data as Map<String, dynamic>);
      
      return car.toMap();
      
  
} on DioException catch (e) {
  print(e);
  return {};
}
  }
}