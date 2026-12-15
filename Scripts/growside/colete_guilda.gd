extends RefCounted
class_name ColeteDaGuilda

## Fatia 135: o colete amarelo da guilda, comprado na Loja por R$340:
## com o fardao da rede, cada frete entregue no prazo paga 55% a mais
## em vez de 40% — quem veste a cor da guilda, a guilda recompensa.

const PRECO_COLETE := 340
const FATOR_COM_COLETE := 1.55
const FATOR_PADRAO := 1.4

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_COLETE):
		return false
	comprado = true
	return true

static func fator_frete() -> float:
	if comprado:
		return FATOR_COM_COLETE
	return FATOR_PADRAO
