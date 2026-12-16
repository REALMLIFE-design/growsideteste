extends RefCounted
class_name FitaMetricaDaEncomenda

## Fatia 550: a fita metrica da banca de encomendas,
## comprada por R$508: cada pacote rende +R$11
## da gorjeta da medida que nao erra um centimetro.

const PRECO_FITA_METRICA := 508
const GORJETA_FITA_METRICA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FITA_METRICA):
		return false
	comprada = true
	return true

static func gorjeta_fita_metrica() -> int:
	if comprada:
		return GORJETA_FITA_METRICA
	return 0
