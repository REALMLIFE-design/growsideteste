class_name BarracaDaFeiraDaEsquina
extends RefCounted

## Fatia 2839: a barraca da feira da esquina armava o teto de lona azul na calçada e a visita que montava a barraca da feira levava a fruta do primeiro caixote e cada visita rendia prata

const PRECO_BARRACA := 7366
const GORJETA_BARRACA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BARRACA)
	comprada = true

static func gorjeta_barraca() -> int:
	return GORJETA_BARRACA if comprada else 0
