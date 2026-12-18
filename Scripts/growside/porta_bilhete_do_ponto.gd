class_name PortaBilheteDoPonto
extends RefCounted

## Fatia 1297: a portinhola de bilhetes na parede do ponto trocava recado entre a moçada da vila e a visita que lia o bilhete engraçado ficava rindo na mesa e cada visita rendia prata

const PRECO_BILHETE := 2740
const GORJETA_BILHETE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BILHETE)
	comprada = true

static func gorjeta_bilhete() -> int:
	return GORJETA_BILHETE if comprada else 0
