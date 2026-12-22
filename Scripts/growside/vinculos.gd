extends RefCounted
class_name Vinculos

## Vinculos da equipe do Smoke Way: funcionario com personalidade nao
## e sobo. Cada membro ganha nivel de vinculo conforme a convivencia
## (contratacao, temporadas vividas juntos) e as falas mudam com o
## nivel — do cumprimento desconfiado a palavra de quem confia de mais.
## Vinculo alto de vendedor acelera a venda passiva do ponto.

const NIVEL_MAXIMO := 3

const FRASES := {
	"Big Tony": [
		"Boss, I only talk loud 'cause the street is loud. Let me handle business.",
		"You dealt straight with me. Big Tony remembers who don't play games.",
		"You hear that? The block already calls this spot OUR spot. And you're the one they ask for.",
	],
	"Roxy": [
		"Sit down. I'll talk when something's worth it.",
		"Saw everything this week. And what I saw, boss, is nobody's got the guts to look this way.",
		"If an ambush ever goes down, I'll be one block ahead. Nobody gets past me without me seeing.",
	],
	"Cass Vane": [
		"Plants are like people: yelling don't grow nothing. Care does.",
		"The backyard crop looks like it eats well. Levi picked the right dirt.",
		"Let me tell you a secret: the strongest smoke comes from patience. And yours is paying off.",
	],
	"Ivy": [
		"Money don't sleep, boss. I count everything.",
		"Profit is profit: every sale goes in my book.",
		"I run the money, profit, and gun sales. You just sign.",
	],
}

static var niveis := {}

static func _nome(nome: String) -> String:
	return Gangue.nome_canonico(nome)

static func nivel(nome: String) -> int:
	var n := _nome(nome)
	return int(niveis.get(n, niveis.get(nome, 0)))

static func subir(nome: String) -> void:
	var n := _nome(nome)
	niveis[n] = mini(nivel(n) + 1, NIVEL_MAXIMO)

static func fala(nome: String) -> String:
	var n := _nome(nome)
	if not FRASES.has(n):
		return ""
	var frases: Array = FRASES[n]
	var indice: int = mini(nivel(n), frases.size() - 1)
	return str(frases[indice])

static func fator_vendedor() -> float:
	var nome := Gangue.nome_canonico("Big Tony")
	var pilao := nivel(nome)
	if not Gangue.contratados.has(nome):
		return 1.0
	return pow(0.9, pilao)
