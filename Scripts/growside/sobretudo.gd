extends RefCounted
class_name SobretudoDoCorre

## Fatia 150: o sobretudo do corre, comprado na Loja por R$380: casaco
## comprido que corta o vento da madrugada. Com ele no corpo, quem
## vende na madrugada paga pelo risco direito — o turno da noite rende
## 35% a mais em vez de 20%. De dia, o casaco e so estilo: nao muda nada.

const PRECO_SOBRETUDO := 380
const FATOR_NOITE_COM_SOBRETUDO := 1.35

static var no_corpo := false

static func comprar() -> bool:
	if no_corpo:
		return false
	if not Grana.gastar(PRECO_SOBRETUDO):
		return false
	no_corpo = true
	return true

static func fator_noite() -> float:
	if no_corpo:
		return FATOR_NOITE_COM_SOBRETUDO
	return TurnosDaCidade.FATOR_NOITE
