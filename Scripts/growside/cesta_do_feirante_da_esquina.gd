class_name CestaDoFeiranteDaEsquina
extends RefCounted

## Fatia 2814: a cesta do feirante da esquina esvaziava no balcao da manha e a visita que levava a cesta vazia emprestada devolvia cheia de notícia da feira e cada visita rendia prata

const PRECO_CESTAFEIRANTE := 7291
const GORJETA_CESTAFEIRANTE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CESTAFEIRANTE)
	comprada = true

static func gorjeta_cestafeirante() -> int:
	return GORJETA_CESTAFEIRANTE if comprada else 0
