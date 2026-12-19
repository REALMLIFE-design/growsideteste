class_name ChapeuzinhoDoPonto
extends RefCounted

## Fatia 2752: o chapeuzinho do ponto pendurava no prego da parede e a visita que esquecia o chapéu voltava na semana com a notícia da chuva e cada visita rendia prata

const PRECO_CHAPEUZINHO := 7105
const GORJETA_CHAPEUZINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHAPEUZINHO)
	comprada = true

static func gorjeta_chapeuzinho() -> int:
	return GORJETA_CHAPEUZINHO if comprada else 0
