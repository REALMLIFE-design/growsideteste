extends Node
class_name VizinhoDedoDuro

## Vizinho Dedo-Duro: todo mundo ve o quintal do trailer. Cada colheita
## feita a ceu aberto chama atencao: o Calor sobe um pouco e, de vez em
## quando, o vizinho denuncia e o Calor sobe gordo. Com a estufa do Lar
## do Levi, a plantacao fica disfarcada: risco cai e a denuncia para de
## acontecer. Investir em disfarce vale mais que vender correndo.

const CALOR_POR_COLHEITA := 8.0
const CALOR_POR_DENUNCIA := 20.0
const CHANCE_DENUNCIA := 0.25

static var denuncias := 0

static func colheita_vista() -> void:
	if LarDoNino.tem("estufa"):
		return
	var fator := CameraDoQuintal.fator_medo()
	Calor.adicionar(CALOR_POR_COLHEITA * fator)
	if randf() < CHANCE_DENUNCIA * fator:
		denuncias += 1
		Calor.adicionar(CALOR_POR_DENUNCIA)
