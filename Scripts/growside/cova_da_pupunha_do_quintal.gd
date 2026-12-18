class_name CovaDaPupunhaDoQuintal
extends RefCounted

## Fatia 3196: palmito de pupunha que o dono plantou pra da daqui a anos

const PRECO_COVAPUPUNHA := 8437
const GORJETA_COVAPUPUNHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAPUPUNHA)
	comprada = true

static func gorjeta_covapupunha() -> int:
	return GORJETA_COVAPUPUNHA if comprada else 0
