class_name BolaDeGudeDaEsquina
extends RefCounted

## Fatia 1264: as bolas de gude desenhadas na calçada da esquina chamavam a meninada da vila pra rodada e os pais que vinham buscar ficavam vendo o jogo e cada visita rendia prata e cada visita rendia prata

const PRECO_GUDE := 2641
const GORJETA_GUDE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUDE)
	comprada = true

static func gorjeta_gude() -> int:
	return GORJETA_GUDE if comprada else 0
