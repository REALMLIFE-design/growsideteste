class_name ResfriadorDeManteigaDoAdegaLote4041
extends RefCounted

## Fatia 4041: Resfriador de Manteiga da Adega, O resfriador de manteiga da adega mantinha os produtos frescos..

const PRECO_MANTEIGA_RESFRIADOR_4041 := 9704
const GORJETA_MANTEIGA_RESFRIADOR_4041 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MANTEIGA_RESFRIADOR_4041)
	comprada = true

static func gorjeta_manteiga_resfriador_4041() -> int:
	return GORJETA_MANTEIGA_RESFRIADOR_4041 if comprada else 0
