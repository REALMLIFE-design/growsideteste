class_name SacolaDeCompraDoPonto
extends RefCounted

## Fatia 2172: a sacola de compra do ponto levava a encomenda na alça de sempre e cada visita rendia prata

const PRECO_SACOLACOMP := 5365
const GORJETA_SACOLACOMP := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SACOLACOMP)
	comprada = true

static func gorjeta_sacolacomp() -> int:
	return GORJETA_SACOLACOMP if comprada else 0
