import 'dart:io'; // Impota a biblioteca Input e Output do Dart
import 'package:http/http.dart' as http;

void main(List<String> arguments) { // main é o ponto de entrada do programa | arguments é uma lista de strings passada no terminal
  const version = '0.0.1'; // constante não pode mudar durante a execução do programa

  if (arguments.isEmpty || arguments.first == 'help') { // Verifica se foi passado nenhum argumento  ou argumento é help
    printUsage();  
  } else if (arguments.first == 'version') {
    print('Dart CLI version: $version');
  } else if (arguments.first == 'search') {
    final inputArgs = arguments.length > 1 ? arguments.sublist(1) : null;
    searchWikipedia(inputArgs);
  } else {
    printUsage();
  }
}

void printUsage() {
  print (
    "The following comands are valid: 'help', 'version', 'search <ARTICLE-TITLE>' "
  );
}

void searchWikipedia(List<String>? arguments) { // Recebe uma lista de String em que o argumento que pode ser nulo
  final String articleTitle;

  if (arguments == null || arguments.isEmpty){
    print('Please provide an arcticle title.');
    articleTitle = stdin.readLineSync() ?? ''; // Recebe um input do usuario e se for nulo usa uma string vazia
  } else {
    articleTitle = arguments.join(' '); // Junta a lista de argumentos passados em uma frase
  }

  print('Looking up articles about "$articleTitle". Please wait.');
  print('Here ya go!');
  print('Current article title: $articleTitle');
}

/*
  Future indica que o retorno dessa função sera uma String como resultado, 
  mas nao retorna imediatamento, porque é uma operação assincrona

  async define que a função é assincrona e permite o uso de await dentro da função
*/
Future<String> getWikipediaArticle(String articleTitle) async {
  final url = Uri.http(
    'en.wikipedia.org', // Dominio da API do Wikipedia
    '/api/rest_v1/page/summary/$articleTitle', // API path for article summary
  );
}

// Writte asynchronous code https://dart.dev/learn/tutorial/async