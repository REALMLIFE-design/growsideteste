class_name MesaDeXadrezDaEsquina
extends RefCounted

## Fatia 1574: a mesa de xadrez da esquina reunia o xeque-mate da tarde e a visita que assistia a partida aprendia o jogo olhando o tabuleiro e cada visita rendia prata

const PRECO_xadrez := 3571
const GORJETA_xadrez := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_xadrez)
	comprada = true

static func gorjeta_xadrez() -> int:
	return GORJETA_xadrez if comprada else 0
