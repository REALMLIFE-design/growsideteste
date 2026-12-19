class_name CaixoteDaCarambolaDaEsquina
extends RefCounted

## Fatia 3099: o caixote da carambola da esquina mostrava a estrela da fruta na vitrine da tarde e a visita que rodou a carambola do caixote em fatias ganhou o prato bonito da banca e cada visita rendia prata

const PRECO_CAIXOTECARAMBOLA := 8146
const GORJETA_CAIXOTECARAMBOLA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXOTECARAMBOLA)
	comprada = true

static func gorjeta_caixotecarambola() -> int:
	return GORJETA_CAIXOTECARAMBOLA if comprada else 0
