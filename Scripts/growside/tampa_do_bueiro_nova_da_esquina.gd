class_name TampaDoBueiroNovaDaEsquina
extends RefCounted

## Fatia 2619: tampa nova de ferro fundido que assobia na chuva da esquina

const PRECO_TAMPABUEIRO := 6706
const GORJETA_TAMPABUEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPABUEIRO)
	comprada = true

static func gorjeta_tampabueiro() -> int:
	return GORJETA_TAMPABUEIRO if comprada else 0
