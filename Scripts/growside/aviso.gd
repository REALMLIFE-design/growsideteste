extends Node
class_name AvisoDaBrisa

## Aviso da Brisa: o coro da quebrada. Quando a pressao aperta, soltar
## o aviso faz o set inteiro fazer coro e a ronda nao enxerga nada por
## um minuto: o Calor congela onde esta (sobe nada, desce o de sempre).
## Item de fuga rapida, nao de milagre: o que ja era quente continua.

const DURACAO_CONGELAMENTO_MS := 60000

static var congelado_ate_ms := 0

static func soltar() -> bool:
	if congelado_ate_ms > 0 and Time.get_ticks_msec() < congelado_ate_ms:
		return false
	congelado_ate_ms = Time.get_ticks_msec() + DURACAO_CONGELAMENTO_MS
	return true

static func congelado() -> bool:
	return congelado_ate_ms > 0 and Time.get_ticks_msec() < congelado_ate_ms
