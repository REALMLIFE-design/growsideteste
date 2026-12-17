extends RefCounted
class_name BolaDeCristalDaRifa

## Fatia 590: a bola de cristal que mostra
## o numero sorteado na veia, comprada por
## R$628: cada visita rende +R$11 do
## apostador que quis conferir o futuro.

const PRECO_CRISTAL := 628
const GORJETA_CRISTAL := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CRISTAL):
		return false
	comprada = true
	return true

static func gorjeta_cristal() -> int:
	if comprada:
		return GORJETA_CRISTAL
	return 0
