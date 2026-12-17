extends RefCounted
class_name CapaDeChuva

## Fatia 132: a capa de chuva do motoboy, comprada na Loja por R$180:
## mesmo com a entrega fria, o frete paga R$45 em vez de R$30 —
## a chuva cai, a corrida continua e o cliente respeita quem chegou.

const PRECO_CAPA := 180
const FRETE_ATRASADO_COM_CAPA := 45
const FRETE_ATRASADO_PADRAO := 30

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CAPA):
		return false
	comprada = true
	return true

static func frete_atrasado() -> int:
	if comprada:
		return FRETE_ATRASADO_COM_CAPA + LanternaDaBicicleta.gorjeta_extra() + GorroDoFrio.gorjeta_extra()
	return FRETE_ATRASADO_PADRAO
