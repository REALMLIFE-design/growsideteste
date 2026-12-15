extends Node
class_name FolhaDaEquipe

## Folha da Equipe: contrato e compromisso. Cada contratado custa R$2 a
## cada 30 segundos de folha. Pagou, a equipe segue firme. Faltou grana,
## o ultimo a entrar desce um nivel de vinculo e vai embora quando zera.
## Chefao que nao paga folha nao manda em nada.

const CUSTO_POR_MEMBRO := 2
const SEGUNDOS_DA_FOLHA := 30.0

static var folhas_pagas := 0
static var folhas_perdidas := 0

var _tick := 0.0

func _process(delta: float) -> void:
	var membros := Gangue.contratados.size()
	if membros <= 0:
		return
	_tick += delta
	if _tick < SEGUNDOS_DA_FOLHA:
		return
	_tick = 0.0
	var folha := membros * CUSTO_POR_MEMBRO
	if Grana.grana >= folha:
		Grana.gastar(folha)
		folhas_pagas += 1
		return
	folhas_perdidas += 1
	var ultimo: String = ""
	for nome in Gangue.ORDEM:
		if Gangue.contratados.has(nome):
			ultimo = nome
	if ultimo.is_empty():
		return
	if Vinculos.nivel(ultimo) > 0:
		Vinculos.niveis[ultimo] = Vinculos.nivel(ultimo) - 1
