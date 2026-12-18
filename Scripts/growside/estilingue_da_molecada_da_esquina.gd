class_name EstilingueDaMolecadaDaEsquina
extends RefCounted

## Fatia 1944: o estilingue da molecada da esquina mirava a manga do quintal do vizinho do muro e a molecada que puxava o estilingue da molecada da esquina fugia da bronca no pé de vento e cada visita rendia prata

const PRECO_estilingue := 4681
const GORJETA_estilingue := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_estilingue)
	comprada = true

static func gorjeta_estilingue() -> int:
	return GORJETA_estilingue if comprada else 0
