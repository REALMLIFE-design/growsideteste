class_name PipoqueiraDoBar
extends RefCounted

## Fatia 1583: a pipoqueira do bar estourava a pipoca do jogo de domingo e a visita que roubava a punhada da pipoqueira ficava pro segundo tempo e cada visita rendia prata

const PRECO_pipoca := 3598
const GORJETA_pipoca := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pipoca)
	comprada = true

static func gorjeta_pipoca() -> int:
	return GORJETA_pipoca if comprada else 0
