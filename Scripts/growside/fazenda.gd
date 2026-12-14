extends Node
class_name FazendaDoPonto

## Fazenda do Ponto: com o ponto fundado e pelo menos 2 membros na
## equipe, a brisa comeca a nascer sozinha. Cada ciclo, a equipe consome
## 1 semente da reserva e entrega brisa direto no estoque. Quem planta
## a mao continua plantando a mao; quem organiza a faccao colhe em
## escala. E o primeiro passo da automacao Smoke Way.

const MEMBROS_MINIMO := 2
const SEGUNDOS_POR_CICLO := 45.0
const SEMENTES_POR_CICLO := 1
const BRISA_POR_CICLO := 2

static var ciclos := 0

var _tick := 0.0

func _process(delta: float) -> void:
	if not PontoFumeway.fundou_algum:
		return
	if Gangue.contratados.size() < MEMBROS_MINIMO:
		return
	_tick += delta
	if _tick < SEGUNDOS_POR_CICLO:
		return
	_tick = 0.0
	if Grana.sementes < SEMENTES_POR_CICLO:
		return
	Grana.sementes -= SEMENTES_POR_CICLO
	Grana.brisa += BRISA_POR_CICLO
	ciclos += 1
