extends Node
class_name CartazDoSet

## Cartaz do Set: propaganda na parede da quadra. Paga o cartaz e por
## dois minutos o nome Smoke Way ta na boca da rua: venda na esquina
## paga 15% a mais. Efemero de proposito, igual o colete: fama se
## renova, nao se estoca.

const PRECO_CARTAZ := 150
const DURACAO_CARTAZ_MS := 120000
const FATOR_FAMA := 1.15

static var ativo_ate_ms := 0

static func pendurar() -> bool:
	if not Grana.gastar(PRECO_CARTAZ):
		return false
	ativo_ate_ms = Time.get_ticks_msec() + DURACAO_CARTAZ_MS
	return true

static func ativo() -> bool:
	return Time.get_ticks_msec() < ativo_ate_ms
