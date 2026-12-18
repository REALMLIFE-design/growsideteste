class_name SacoDeCarvaoDaAdega
extends RefCounted

## Fatia 2320: saco de carvao aquecia a noite toda e cada visita rendia prata

const PRECO_SACOCARV := 5809
const GORJETA_SACOCARV := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SACOCARV)
	comprada = true

static func gorjeta_sacocarv() -> int:
	return GORJETA_SACOCARV if comprada else 0
