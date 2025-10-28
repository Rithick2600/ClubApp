abstract class Two{
  void data(){
    print("object mixin 2");
  }

  void newdata();
}

abstract class Threee{
 
  void data(){
    print("object mixin 3");
  }

  void newdata();
}


class neww extends Two
{
  @override
  void newdata() {
    // TODO: implement newdata
  }

}

class news implements Two
{
  @override
  void data() {
    // TODO: implement data
  }

  @override
  void newdata() {
    // TODO: implement newdata
  }


}

mixin Mixed implements Two{

}

mixin Mixed2{
  void mixed2(){
    print("object");
  }
}

class MixClass with Mixed,Mixed2 {// cant use class or abstract class in with
  @override
  void data() {
    // TODO: implement data
    mixed2();
  }

  @override
  void newdata() {
    // TODO: implement newdata
  }

}

