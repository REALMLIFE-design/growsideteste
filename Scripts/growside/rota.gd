extends RefCounted
class_name RotaDaMoto

## A rota conhecida do motoboy: depois de tantas corridas, o Nino
## decorou os atalhos da quebrada. Upgrade de R$300 na Loja do celular:
## o cooldown entre fretes cai pra 60% — 90 s viram 54 s. O prazo da
## entrega continua o mesmo: atalho encurta a espera, nao a pressa.

const PRECO_ROTA := 300
const FATOR_COOLDOWN := 0.6

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ROTA):
		return false
	comprada = true
	return true

static func fator_cooldown() -> float:
	if comprada:
		return FATOR_COOLDOWN
	return 1.0
