

class Livro implements ItemBiblioteca {
  String titulo;
  String autor;
  int anoPublicacao;
  bool emprestado;

  Livro(this.titulo, this.autor, this.anoPublicacao)
      : emprestado = false;

  void emprestar() {
    if (!emprestado) {
      emprestado = true;
    }
  }

  void devolver() {
    emprestado = false;
  }

  String exibirInfo() {
    return ("$titulo $autor, $anoPublicacao");
  }

  @override
  String getTitulo() => titulo;

  @override
  int getAno() => anoPublicacao;

  @override
  bool isDisponivel() => !emprestado;
}

class Usuario{

  String nome;
  int id;
  String email;
  List<Livro> livrosEmprestados = [];

  Usuario(this.nome, this.id, this.email);

  
  Usuario.semEmail(this.nome, this.id) : email = "email@nao.informado";

  factory Usuario.novo(){
    return Usuario("Visitante", DateTime.now().microsecondsSinceEpoch,
     "visitante@biblioteca.com");
  }

}

abstract class ItemBiblioteca {
  String getTitulo();
  int getAno();
  bool isDisponivel();
}

class Biblioteca{

  String nome;

  List<Livro> livros = [];

  List<Usuario> usuarios = [];

  Biblioteca(this.nome);

  void adicionarLivro(Livro livro){

    livros.add(livro);

  }

  void registrarUsuario(Usuario usuario){
    usuarios.add(usuario);
  }

  emprestarLivro(String titulo, int idUsuario){

    Livro? livroEncontrado;
    Usuario? usuarioEncontrado;

    for ( var livro in livros){
      if(livro.titulo == titulo && livro.isDisponivel()){
        livroEncontrado = livro;
        break;
      }
    }

    for ( var usuario in usuarios){
      if(usuario.id == idUsuario){
        usuarioEncontrado = usuario;
        break;
      }
    }

    if(livroEncontrado != null && usuarioEncontrado!= null){
        livroEncontrado.emprestar();
        usuarioEncontrado?.livrosEmprestados.add(livroEncontrado);
        print('Empréstimo realizado: "${livroEncontrado.titulo}" para ${usuarioEncontrado.nome}');
      }
  }

  void listarLivrosDisponiveis(){
      print("Livros Disponíveis: ");
      for(var livro in livros){
        if(livro.isDisponivel()){
          print("${livro.exibirInfo()}");
        }
      }
    }

    
  
  
}

void main(){

  Biblioteca biblioteca = Biblioteca("Biblioteca Central");

  print("===${biblioteca.nome}===\n");

  biblioteca.adicionarLivro(Livro("1984 ", "George Orwell", 1949));
  biblioteca.adicionarLivro(Livro("A Vida e Obra de Cazé", "Filipe Maciel", 2024));
  biblioteca.adicionarLivro(Livro("Harry Potter e o prisioneiro de azKaban", "J.K. Rowling", 2006));

  Usuario usuario1 = Usuario("Dawyla", 123, "dawyla@gmail.com");
  Usuario usuario2 = Usuario("Sara", 456, "");

  biblioteca.registrarUsuario(usuario1);
  biblioteca.registrarUsuario(usuario2);
  
  biblioteca.listarLivrosDisponiveis();
  print("");

  biblioteca.emprestarLivro("1984", 123);
  biblioteca.emprestarLivro("Harry Potter e o prisioneiro de azKaban", 456);

  print("\nLivros Disponíveis após empréstimos: ");
  biblioteca.listarLivrosDisponiveis();
}



