extends RefCounted
class_name MarmitaDaVo

## Marmita da Vo: a vo do Levi manda marmita com feijao de verdade
## quando ele visita. R$25 e o custo dos ingredientes que o Levi
## repoe pra vó. Comendo, o corpo regenera +5 de vida por segundo
## por 3 minutos. Efemero de proposito: comida boa se renova, nao
## se estoca.

const PRECO_MARMITA := 25
const DURACAO_MS := 180000
const REGEN_EXTRA := 5.0

static var ativa_ate_ms := 0

static func comer() -> bool:
	if not Grana.gastar(PRECO_MARMITA):
		return false
	ativa_ate_ms = Time.get_ticks_msec() + DURACAO_MS + LancheiraDaVo.duracao_extra()
	return true

static func ativa() -> bool:
	return Time.get_ticks_msec() < ativa_ate_ms

static func regen_extra() -> float:
	if ativa():
		# Fatia 162 (Refri Gelado da Vó): com o refri na marmita, o corpo regenera mais.
		return REGEN_EXTRA + RefriGeladoDaVo.regen_bonus() + GeladeiraDoTrailer.regen_extra()
	return 0.0
