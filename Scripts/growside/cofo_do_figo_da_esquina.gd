class_name CofoDoFigoDaEsquina
extends RefCounted

## Fatia 3309: O cofo de cipó peneirando os figos maduros na banca da esquina, o melhor descendo e o resto ficando.

const PRECO_COFOFIGO := 8776
const GORJETA_COFOFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COFOFIGO)
	comprada = true

static func gorjeta_cofofigo() -> int:
	return GORJETA_COFOFIGO if comprada else 0
