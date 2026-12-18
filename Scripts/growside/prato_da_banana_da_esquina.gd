class_name PratoDaBananaDaEsquina
extends RefCounted

## Fatia 3084: o prato da banana da esquina de folha grande embalava a duzia da banca sem amassar o cacho e a visita que embrulhou no prato da banana levou a fruta inteira pra casa e cada visita rendia prata

const PRECO_PRATOBANANA := 8101
const GORJETA_PRATOBANANA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRATOBANANA)
	comprada = true

static func gorjeta_pratobanana() -> int:
	return GORJETA_PRATOBANANA if comprada else 0
