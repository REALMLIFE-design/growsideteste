extends RefCounted
class_name BandeirolaDoPonto

## Fatia 579: a bandeirola colorida que balanca
## sobre a banca do ponto, comprada por
## R$595: cada visita rende +R$11 da alegria
## do fregues que viu as bandeirinhas ao vento.

const PRECO_BANDEIROLA := 595
const GORJETA_BANDEIROLA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BANDEIROLA):
		return false
	comprada = true
	return true

static func gorjeta_bandeirola() -> int:
	if comprada:
		return GORJETA_BANDEIROLA
	return 0
