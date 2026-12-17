extends RefCounted
class_name VassouraDaMadrugada

## Fatia 236: a vassoura da madrugada, comprada na Loja por R$220.
## Faxina de madrugada esfrega fundo: ninguem de olho, a sujeira
## sai inteira — a faxina certa feita na madrugada remove +5 de
## Calor a mais.

const PRECO_VASSOURA := 220
const CALOR_NOITE := 5.0

static var comprada := false

static func comprar() -> bool:
    if comprada:
        return false
    if not Grana.gastar(PRECO_VASSOURA):
        return false
    comprada = true
    return true

static func calor_noite() -> float:
    if comprada and TurnosDaCidade.noite:
        return CALOR_NOITE
    return 0.0
