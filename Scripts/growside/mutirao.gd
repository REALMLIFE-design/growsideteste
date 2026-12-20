extends RefCounted
class_name MutiraoDaFaxina

## Mutirao da faxina: o Levi reune a equipe e cada um lava um canto
## do ponto — pneu, muro, beco. Custo fixo de R$100 (material de
## limpeza e um lanche pra galera), exige pelo menos 2 contratados e
## remove 30 de Calor de uma vez. Depois do mutirao a galera descansa:
## cooldown de 10 minutos.

const CUSTO_MUTIRAO := 100
const CALOR_REMOVIDO := 30.0
const MINIMO_DA_EQUIPE := 2
const COOLDOWN_MS := 600000

static var mutiroes := 0
static var pronto_em_ms := 0

static func pode_chamar() -> bool:
	if Gangue.contratados.size() < MINIMO_DA_EQUIPE:
		return false
	if Calor.nivel <= 0.0:
		return false
	return Time.get_ticks_msec() >= pronto_em_ms

static func segundos_restantes() -> int:
	var restante := pronto_em_ms - Time.get_ticks_msec()
	return int(ceil(restante / 1000.0)) if restante > 0 else 0

static func chamar() -> bool:
	if not pode_chamar():
		return false
	if not Grana.gastar(CUSTO_MUTIRAO):
		return false
	# Fatia 133 (Lanche da Galera): com o lanche, o mutirao lava mais fundo.
	Calor.nivel = maxf(Calor.nivel - LancheDaGalera.calor_removido(), 0.0)
	# Fatia 175 (Vassoura da Galera): com a vassoura, cada canto varre mais.
	Calor.nivel = maxf(Calor.nivel - VassouraDaGalera.calor_extra(), 0.0)
	pronto_em_ms = Time.get_ticks_msec() + COOLDOWN_MS
	mutiroes += 1
	return true
