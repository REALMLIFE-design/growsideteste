class_name GaiolaDoSabiaDoQuintal
extends RefCounted

## Fatia 1376: a gaiola de taquara no alpendre do quintal guardava o sabiá que cantava a manhã e a visita que acordava com o canto já levantava com o dia emprestado e cada visita rendia prata

const PRECO_GAIOLA := 2977
const GORJETA_GAIOLA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GAIOLA)
	comprada = true

static func gorjeta_gaiola() -> int:
	return GORJETA_GAIOLA if comprada else 0
