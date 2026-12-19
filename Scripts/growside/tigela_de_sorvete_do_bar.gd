class_name TigelaDeSorveteDoBar
extends RefCounted

## Fatia 3637: Tigela de Sorvete do Bar, A tigela de sorvete do bar sobremesa gelada para a visita no fim da noite..

const PRECO_SORVETE := 9300
const GORJETA_SORVETE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SORVETE)
	comprada = true

static func gorjeta_sorvete() -> int:
	return GORJETA_SORVETE if comprada else 0
