import 'package:flutter/material.dart';
import 'Idol.dart';
/*
enum Status{
  approved,
  pending,
  rejected,
}
*/

//Dart에서는 같은 이름으로 매개변수 타입/형식을 달리해서 오버로드 할 수 없음!!!
//함수 오버로딩을 지원하지 않고 선택적 매개변수, 네임드 매개변수로 처리
/*
//포지셔널 매개변수
int addTwoNumbers(int a, int b){
  return a + b;
}
*/
//네임드 매개변수
/*
int addTwoNumbers({
  required int a,
  required int b,
}){
  return a + b;
}
*/
/*
//required 키워드는 매개변수가 null값이 불가능한 타입이면 기본값을 지정해주거나 필수로 입력해야 한다는 의미
int addTwonumbers(int a, [int b = 2]){
  return a+ b;
}
*/
/*
//네임드 파라미터에 기본 값을 적용. required생략해주고 등호 다음에 원하는 기본값을 입력
int addTwoNumbers({
  required int a,
  int b = 2,
}){
  return a + b;
}
*/

/*
//포지셔널 파라미터와 네임드 파라미터를 섞어서 사용 가능.
//이때 포지셔널 파라미터가 네임드 파라미터보다 반드시 먼저 위치해야 함.
int addTwoNumbers(int a,{
required int b,
int c = 4,
}){
  return a + b + c;
}
*/

/*
//typedef키워드는 함수의 시그니처를 정의하는 값으로 보면 됨.
//여기서 시그니처는 반환값 타입(void), 매개변수 개수와 타입 등을 말함.
//즉 함수 선언부를 정의하는 키워드
//함수가 무슨 동작을 하는지에 대한 정의는 없음(오직 모양-타입-만 정의)
//시그니처에 맞춘 함수를 만들어서 사용하면 됨.
typedef Operation = void Function(int x, int y);

//아래의 두 함수는 Operation 타입 시그니처를 만족하므로 Operation변수에 할당 가능
//${} 문자열 보간. 변수 하나인 경우에는 {}생략 가능($a), 연산이나 함수 호출같은 표현식은 반드시 ${}사용
void add (int x, int y){
  print('결괏값 : ${x + y}');
}

void substract(int x, int y){
  print('결괏값 : ${x - y}');
}

//매개변수 oper는 함수를 받을 수 있는 변수. 함수를 값처럼 전달받아 나중에 실행할 수 있음
void calculate(int x, int y, Operation oper){
  oper(x, y);
}
*/

void main() {

  // 기본 생성자 사용
  Idol blackPink = Idol('블랙핑크', 4);
  blackPink.sayName();

  //fromMap이라는 네임드 생성자 사용
  Idol bts = Idol.fromMap({
    'name' : 'BTS',
    'membersCount' : 7,
  });

  bts.sayName();



  /*
  //객체지향(OOP)
  //Idol blackPink = Idol(); //Idol인스턴스 생성 : 클래스명()
  Idol blackPink = Idol('블랙핑크');


  //메서드 실행
  blackPink.sayName();

  //name에 'BTS'저장
  Idol bts = Idol('BTS');
  bts.sayName();
  */






  //함수와 람다
  /*
  //함수의 일반적인 특징 : 함수는 한번만 작성하고 재사용이 가능. 반환값이 없을 때는 void사용
  //print(addTwoNumbers(1, 2));

  //Dart함수에서 매개변수를 지정하는 방법으로 순서가 고정된 매개변수(포지셔널 파라미터, 위치 매개변수라고도 함)와
  //이름이 있는 매개변수(네임드 파라미터, 명명된 매개변수라고도 함)
  //포지셔널 파라미터는 입력된 순서대로 매개변수에 값이 지정됨.
  //네임드 파라미터는 순서와 관계 없이 지정하고 싶은 매개변수의 이름을 이용해 값을 입력할 수 있음.
  //키와 값 형태로 매개변수를 입력하면 되므로 입력 순서는 중요하지 않음.
  //print(addTwoNumbers(a: 1, b: 2));

  //print(addTwonumbers(1));

  //print(addTwoNumbers(a: 1));

  //print(addTwoNumbers(1, b: 3, c:7));
  */
  /*
  //익명 함수와 람다 함수
  //익명 함수와 람다 함수는 둘 다 함수 이름이 없고 일회성으로 사용된다는 공통점이 있음.
  //다트에서는 익명함수와 람다함수를 구분하지 않음. 편의를 위해 기본적인 익명 함수와 람다식을 사용하는 익명함수로 나누어 설명
  //익명함수 : (매개변수){ 함수 바디 }
  //람다함수 : (매개변수) => 단 하나의 스테이트먼트
  //익명함수에서 {}를 빼고 =>를 추가한 것이 람다함수.
  //매개변수는 아예 없거나 하나 이상이어도 됨.
  //익명함수와 달리 코드 블록을 묶는 {}가 없는 람다는 함수 로직을 수행하는 스테이트먼트가 딱 하나여야 함.(한줄이 아님. 명령 단위가 하나)
  //람다함수는 이름을 정하고 미리 선언할 필요가 없어서 글로벌 스코프로 다룰 필요가 없음.
  //하나의 스테이트먼트만 다루기 때문에 적절히 사용하면 간결하게 코드 작성(실행하는 위치에 로직 코드가 있기 때문)하고 가독성 높음
  //콜백 함수나 리스트의 map(), reduce(), fold()함수 등에서 일회성이 높은 로직을 작성할 때 주로 사용
  
  //List<int> numbers = [1,2,3,4,5];
  /*
  //일반 함수로 모든 값 더하기
  final allMembers = numbers.reduce((value, element){
    return value + element;
  });
  */

  /*
  //람다 함수로 모든 값 더하기
  final allMembers = numbers.reduce((value, element) => value + element);
  */

  //print(allMembers);
  */

  /*
  //typedef와 함수

  //typedef는 일반적 변수의 type처럼 사용 가능
  Operation oper = add; //add함수의 참조(주소)를 oper변수에 저장
  oper(1,2); //oper가 가리키는 함수 add를 호출

  //substract()함수도 Operation에 해당되는 시그니처이므로 oper 변수에 저장 가능
  oper = substract; //oper변수에 다른 함수 substract를 할당
  oper(1,2);
  //다트에서 함수는 일급 객체 이므로 함수를 값처럼 사용할 수 있음(퍼스트 클래스 시티즌, 일급 시민이라고도 함)
  //그래서 플러터에서는 typedef으로 선언한 함수를 다음과 같이 매개변수로 넣어 사용
  //함수도 변수처럼 저장, 전달, 반환 가능
  
  calculate(1, 2, add); //calculate호출 시 add 함수의 참조를 전달. calculate안에서 oper(x,y) -> add(1,2) 실행
  */

  //try...catch
  /*
  try{

    //에러가 없을 떄 실행할 로직
    final String name = '코드팩토리';

    throw Exception('이름이 잘못됐습니다.');
    print(name);

  }catch(e, s){ //catch는 첫번째 매개변수에 에러 정보를 전달 //모든 예외 + 스택추적 받음
    //에러가 있을 때 실행할 로직
    //print('에러 내용: $e');
    //print('스택 정보: $s');
    debugPrint('에러 내용: $e');
    debugPrint('발생 위치:\n$s');
  }
  */
  /*
  try {
    int result = int.parse('a'); // FormatException 발생
    print(result);
  } on FormatException catch (e) { //특정타입 + 에러객체 받음
    print('숫자 변환 오류 발생!');
    print('에러 내용: $e');
  } on Exception catch (e) {
    print('일반 예외 발생: $e');
  } catch (e) {
    print('알 수 없는 예외 발생: $e');
  } finally {
    print('try-catch 끝!');
  }
  */
  /*
  //연산자
  //기본 수치 연산자 가능(+,-,*,/,%,단항연산자(++,--,+=,-=,*=,/=))

  //null관련 연산자: Dart 언어에서는 변수 타입이 null값을 가지는지 여부를 직접 지정해줘야 함.
  /*
  double? number1 = null; //타입 뒤에 "?"를 추가해줘야 null값이 저장될 수 있음.
  print(number1);
   */
  //타입 뒤에 ?를 추가해주면 null값이 저장될 수 있음.
  //null을 가질 수 있는 변수에 새로운 값을 추가할 때 ??를 사용하면 기존에 null인 때만 값이 지정되도록 할 수도 있음
  /*
  double? number; //자동으로 null값 지정
  print(number);

  number ??=3; //??를 사용하면 기존 값이 null일 때만 저장됨.
  print(number);

  number ??=4; //null이 아니므로 3이 유지
  print(number);
  */
  //값 비교 연산자(>,<,>=,<=,==,!=)
  //타입 비교 연산자(is int, is String, is! int, is! String)
  //논리 연산자(&&, ||)
  */
  /*
  //제어문(if문, switch문, for문, while문, do..while문)
  Status status = Status.approved;

  switch(status){
    case Status.approved:
    //approved값이기 때문에 다음 코드가 실행
    print('승인상태입니다.');
    break;

    case Status.pending:
    print('대기상태입니다.');
    break;

    case Status.rejected:
    print('거절 상태입니다.');
    break;

    default:
      print('알 수 없는 상태입니다.');
  }

  //Enum의 모든 수를 리스트로 반환
   print(Status.values);
  */

  //List<String> blackPinkList = ['리사', '지수', '제니', '로제'];
  //컬렉션 : 여러 값을 하나의 변수에 저장할 수 있는 타입.
  //서로의 타입으로 자유롭게 형변환이 가능.

  //-List : 여러 값을 순서대로 저장. 리스트의 구성단위를 원소 라고 함.
  //리스트명[인덱스] 형식으로 특정 원소에 접근할 수 있음.
  //리스트에 넣을 타입을 <>사이에 명시할 수 있음
  /*
  print(blackPinkList);
  print(blackPinkList[0]);
  print(blackPinkList[3]);
  print(blackPinkList.length);
  blackPinkList[3] = '코드팩토리';
  print(blackPinkList);
  */
  // 리스트 타입 기본 제공 함수 : add(), where(), map(), reduce()
  /*
  //add()함수 : 리스트의 끝에 추가
  blackPinkList.add('코드팩토리');
  print(blackPinkList);
  */
  /*
  // where()함수 : List 값들을 순서대로 순회하면서 특정 조건에 맞는 값만 필터링.
  //매개변수에 함수를 입력해야하며 입력된 함수는 기존 값을 하나씩 매개변수로 입력받음.
  //각 값별로 true를 반환하면 값을 유지, false를 반환하면 값을 버림
  //순회가 끝나면 유지된 값들을 기반으로 이터러블이 반환됨.
  
  //, ->여러줄 함수 호출 / 리스트 / 맵에서 포맷팅 용도로 사용
  final newList = blackPinkList.where(
      (name) => name == '리사' || name == '지수', //리사 또는 지수만 유지
  );
  print(newList);
  print(newList.toList()); //Iterable을 List로 다시 변환할 때 .toList()사용
  */
  /*
  //map()함수 : List에 있는 값들을 순서대로 순회하면서 값을 변경할 수 있음.
  //매개변수에 함수를 입력해야 하며 입력된 함수는 기존 값을 하나씩 매개변수로 입력받음.
  //반환하는 값이 현잿값을 대체하며 순회가 끝나면 Iterable이 반환됨.(블랙핑크 리사,블랙핑크 지수,블랙핑크 제니,블랙핑크 로제)
  final newBlackPink = blackPinkList.map(
        (name) => '블랙핑크 $name', //리스트의 모든 값 앞에 '블랙핑크' 추가
  );
  print(newBlackPink);
  //Iterable을 List로 다시 변환하고 싶을때 .toList()사용[블랙핑크 리사,블랙핑크 지수,블랙핑크 제니,블랙핑크 로제]
  print(newBlackPink.toList());
  */
  /*
  //-reduce() : List의 모든 요소를 하나로 합칠 때 사용. 반환값 : 리스트 멤버타입(Iterable이 아님)-> 리사,지수,제니,로제
  //매개변수 value : 지금까지 누적된 값 / element: 현재 순회중인 리스트 요소
  //즉 reduce()함수는 순회할 때마다 값을 쌓아하는 특징이 있음 : 이전 순회 결과를 다음 순회에서 누적해서 사용함.
  final allMembers = blackPinkList.reduce((value, element) => value + ','+element); //리스트를 순회하며 값들을 더함
  print(allMembers);
  //reduce()함수는 매개변수로 (익명)함수를 입력받고 해당 함수는 매개변수 2개를 입력 받음.
  //순회가 처음 시작될 때 첫번째 매개변수(value)는 리스트의 첫 번째 값을 받게 되고 두번째 매개변수(element)는 지수를 받게됨.
  //첫번째 순회 이후로는 첫번째 매개변수에 기존 순회에서 반환한 값이 첫번째 매개변수에 입력되고 리스트에서의 다음 값이 (제니) 두번째 매개변수에 입력됨.
  //리스트 내부의 값들을 점차 더해가는 기능으로 사용됨.
  */
  /*
  //fold() : reduce()함수와 논리는 같지만 reduce()함수는 함수가 실행되는 리스트 요소들의 타입이 같아야 하지만 fold()함수는 어떤 타입이든 반환 가능
  //fold()함수는 reduce()함수의 특수 형태. 리스트를 구성할 값들의 타입 제약이 없으므로 첫번쨰 매개변수에 시작할 값을 지정하고,
  //두번째 매개변수에는 작동하는 함수를 입력.
  //element.length => 리사(2), 지수(2), 제니(2), 로제(2)
  //첫번째 매개변수 0 : 누적 시작 값
  //두번째 매개변수 (value, element) => value + element.length : 누적함수
  //value : 지금까지 누적된 값 / element : 현재 리스트 요소 / <int> : 반환 타입 지정
  //첫번째 호출 : value= 0, element = '리사' -> 함수실행 : 0+2 = 2
  final allMembers = blackPinkList.fold<int>(0, (value, element) => value + element.length);
  print(allMembers);
  */
  /*
  Map<String, String> dictionary = {
    'Harry Potter' : '해리 포터',
    'Ron Weasley' : '론 위즐리',
    'Hermione Granger' : '헤르미온느 그레인저'
  };
  //-Map 타입: key, value쌍을 저장하여 특정 키값을 기반으로 빠르게 값을 검색 Map<키타입, 값타입> 맵이름
  /*
  print(dictionary['Harry Potter']);
  print(dictionary['Hermione Granger']);
  */
  //키와 값 반환받기 : 값을 반환받고 싶은 Map 타입의 변수에 key와 value 게터를 실행
  print(dictionary.keys);
  print(dictionary.values);
  */
  /*
  //-Set  타입 : 중복 데이터 제거(중복 없는 값들의 집합-유일성 보장) Set<타입> 세트이름
  Set<String> blackPink = {'로제','지수','리사','제니','제니'}; //제니 중복

  print(blackPink);
  print(blackPink.contains('로제')); //값이 있는지 확인
  print(blackPink.toList()); //리스트로 변환

  List<String> blackPink2 = ['로제', '지수', '지수'];
  print(Set.from(blackPink2)); //List 타입을 Set 타입으로 변환
  */
  /*
  //enum : 한 변수의 값을 몇가지 옵션으로 제한하는 기능.
  Status status = Status.approved;
  print(status);
  */
  /*
  //변수타입 직접 지정
  //String 문자열
  String name = '코드팩토리';

  //int  정수
  int isInt = 10;

  //double 실수
  double isDouble = 2.5;

  //bool  불리언
  bool isTrue = true;

  print(name);
  print(isInt);
  print(isDouble);
  print(isTrue);
*/
 /*
  //final은 런타임, const는 빌드 타임 상수.
  final String name = '블랙핑크';
  name = 'BTS'; //에러 발생. final로 선언한 변수는 선언 후 값을 변경할 수 없음

  const String name2 = 'BTS';
  name2 = '블랙핑크'; //에러발생. const로 선언한 변수는 선언 후 값을 변경할 수 없음

  //DateTime.now() 함수가 실행되는 순간의 날짜 및 시간을 제공(런타임 / 실행을 해봐야 값을 알 수 있음)
  final DateTime now = DateTime.now();
  print (now);
  //final을 사용했으니  now 값이 한 번 저장되면 추후 변경할 수 없음.

  //반면  const를 사용하면 에러. const로 지정한 변수는 빌드 타임에 값을 알 수 있어야 하는데
  //DateTime.now()함수는 런타임에 반환되는 값을 알 수 있기 때문.
  //코드를 실행하지 않은 상태에서 값이 확정되면  const, 실행될 때 확정되면 final을 사용.

  */
/*
  //var 타입은 변수의 값을 사용해서 변수의 타입을 유추하는 키워드
  //타입을 한 번 유추하면 추론된 타입이 고정되어 고정된 변수 타입과 다른 변수 타입의 값을 같은 변수에 다시 저장하면 에러
  //dynamic 키워드를 사용하면 변수의 타입이 고정되지 않아서 다른 타입의 값 저장 가능
  dynamic name = '코드팩토리';
  print(name);
  name = 1;
  print(name);
*/
/*
  var name = '코드팩토리';
  print(name);

  //변숫값 변경 가능
  name = '골든래빗';
  print(name);

  //변수명 중복은 불가능
  //그래서 다음 코드에서 주석을 제거하면 코드에서 에러 발생
  //var name = '김고은';
*/
/*
  //출력
  //print('hello world');
*/
  /*runApp(const MyApp());*/
}
/*

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'You have pushed the button this many times:',
            ),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
*/
