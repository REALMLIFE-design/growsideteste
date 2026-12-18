class_name PratoDaCarambolaDaEsquina
extends RefCounted

## Fatia 3144: o prato da carambola da esquina de folha forte mostrava as fatias em estrela na banca da tarde e a visita que levou o prato da carambola ganhou as sobras doces da vitrine e cada visita rendia prata

const PRECO_PRATOCARAMBOLA := 8281
const GORJETA_PRATOCARAMBOLA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRATOCARAMBOLA)
	comprada = true

static func gorjeta_pratocarambola() -> int:
	return GORJETA_PRATOCARAMBOLA if comprada else 0
