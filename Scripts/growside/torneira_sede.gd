extends RefCounted
class_name TorneiraDaSede

## Fatia 581: a torneira de agua gelada que
## refresca a rodada da sede, comprada por
## R$601: cada visita rende +R$11 do alivio
## do fregues que bebeu agua fresquinha.

const PRECO_TORNEIRA := 601
const GORJETA_TORNEIRA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TORNEIRA):
		return false
	comprada = true
	return true

static func gorjeta_torneira() -> int:
	if comprada:
		return GORJETA_TORNEIRA
	return 0
