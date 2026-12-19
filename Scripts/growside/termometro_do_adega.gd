class_name TermometroDoAdega
extends RefCounted

## Fatia 3645: Termometro da Adega, O termometro da adega controlava a temperatura ideal das garrafas..

const PRECO_TEMPERATURA := 9308
const GORJETA_TEMPERATURA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TEMPERATURA)
	comprada = true

static func gorjeta_temperatura() -> int:
	return GORJETA_TEMPERATURA if comprada else 0
