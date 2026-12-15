extends RefCounted
class_name AbrigoDoPonto

## Fatia 342: o abrigo de lona que o Nino armou sobre a banca do
## ponto de ônibus, comprada no celular por R$230: fregues senta na
## sombra, espera o busão sem aperto e deixa a gorjeta da sombra
## em cada venda da rua.

const PRECO_ABRIGO := 230
const GORJETA_POR_VENDA := 8

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ABRIGO):
		return false
	comprada = true
	return true

static func gorjeta_sombra() -> int:
	if comprada:
		return GORJETA_POR_VENDA
	return 0
