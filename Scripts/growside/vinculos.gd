extends RefCounted
class_name Vinculos

## Vinculos da equipe do Smoke Way: funcionario com personalidade nao
## e sobo. Cada membro ganha nivel de vinculo conforme a convivencia
## (contratacao, temporadas vividas juntos) e as falas mudam com o
## nivel — do cumprimento desconfiado a palavra de quem confia de mais.
## Vinculo alto de vendedor acelera a venda passiva do ponto.

const NIVEL_MAXIMO := 3

const FRASES := {
	"Pilão": [
		"Chefe, eu so falo alto porque a rua e barulhenta. Deixa o servico comigo.",
		"Voce fechou comigo sem enrolar. Pilao lembra de quem nao enrola.",
		"Ta sabendo? A quadra ja chama o ponto de NOSSO ponto. E a voce que eles perguntam.",
	],
	"Vidraceira": [
		"Senta ai. Eu falo quando tiver coisa que valesse a pena.",
		"Vi tudo essa semana. E o que eu vi, chefe, e que ninguem tem coragem de olhar pra ca.",
		"Se um dia rolar emboscada, eu avanto uma rua antes. E ninguem passa por mim sem eu ver.",
	],
	"Seu Dino": [
		"Planta e igual gente: quem grita nao cria. Quem cuida, cria.",
		"O rocado ta com cara de quem come bem. O Levi soube escolher a terra.",
		"Deixa eu te contar um segredo: a brisa mais forte nasce da paciencia. E a tua tem dado certo.",
	],
	"Dona Vera": [
		"O dinheiro nao dorme, chefe. Eu conto tudo.",
		"Lucro e lucro: cada venda entra na minhaplanilha.",
		"Gerencio grana, lucro e vendas de armas. Voce so assina.",
	],
}

static var niveis := {}

static func nivel(nome: String) -> int:
	return int(niveis.get(nome, 0))

static func subir(nome: String) -> void:
	niveis[nome] = mini(nivel(nome) + 1, NIVEL_MAXIMO)

static func fala(nome: String) -> String:
	if not FRASES.has(nome):
		return ""
	var frases: Array = FRASES[nome]
	var indice: int = mini(nivel(nome), frases.size() - 1)
	return str(frases[indice])

static func fator_vendedor() -> float:
	var pilao := nivel("Pilão")
	if not Gangue.contratados.has("Pilão"):
		return 1.0
	return pow(0.9, pilao)
