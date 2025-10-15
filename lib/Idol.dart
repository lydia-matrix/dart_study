//네임드 생성자
//클래스를 생성하는 여러 방법을 명시하고 싶을때
class Idol{
  
  final String name;
  final int membersCount;
  
  //생성자
  Idol(String name, int membersCount) 
  //1개 이상의 변수를 저장하고 싶을 때 , 기호로 연결
      : this.name = name,
        this.membersCount = membersCount;
  
  //네임드 생성자
  //{클래스명.네임드 생성자명} 형식
  Idol.fromMap(Map<String, dynamic> map)
      : this.name = map['name'],
        this.membersCount = map['membersCount'];

  void sayName(){
    print('저는 ${this.name}입니다. ${this.name} 멤버는 ${this.membersCount}명입니다.');
  }

}

/*
class Idol{

  /*
  //멤버변수 선언
  String name = '블랙핑크';
  */

  //생성자에서 입력받는 변수들은 일반적으로 final 키워드 받음
  //객체생성 시 한번 초기화하면 그 이후에는 변경 불가(한 객체 안에서 한번)
  final String name;

  //생성자 선언: 클래스와 같은 이름/ 함수의 매개변수를 선언하는 것처럼 매개변수를 지정해줌
  
  //생성자 초기화 리스트(: 뒤에 오는 부분을 초기화리스트라고 부름)
  //객체가 생성될 때 생성자 본문{}이 실행되기 전에 멤버 변수를 초기화 할 수 있음
  //생성자명(매개변수) : 멤버변수 = 값
  //용도 : final변수 초기화 / 부모 클래스 생성자 호출 / 여러 멤버 초기화
  //실행순서 : 생성자 본문보다 먼저 실행
  //Idol(String name) : this.name = name;


  //this를 사용할 경우 해당되는 변수에 자동으로 매개변수 저장
  //생성자의 매개변수를 변수에 저장하는 과정 생략
  Idol(this.name);

  //메서드
  void sayName(){

    //추가코드
    //String name = '르세라핌';

    //Idol 글래스의 name 변수 지칭
    print('저는 ${this.name}입니다.');

    //스코프 안에 같은 속성 이름이 하나만 존재한다면 this 생략(추가코드로 인해 르세라핌 출력)
    //print('저는 $name입니다.');
  }

}
*/
 