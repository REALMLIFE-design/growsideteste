extends RefCounted
class_name VozDoChefao

## Voz do Chefao: um modulo extra na antena da FM Pirata que
## retransmite o recado do Comendador pra quebrada inteira. Instala
## na porta da FM por R$350: com a voz no ar, cada encomenda entregue
## ao Comendador sobe 2 de respeito em vez de 1 — o nome do Smoke Way
## ecoando na frequencia do chefao vale o dobro.

const PRECO_VOZ := 350

static var instalada := false

static func instalar() -> bool:
	if instalada:
		return false
	if not FmPirata.comprada:
		return false
	if not Grana.gastar(PRECO_VOZ):
		return false
	instalada = true
	return true

static func respeito_ganho(atual: int) -> int:
	var ganho := 1
	if instalada and FmPirata.no_ar:
		ganho = 2
	return mini(atual + ganho, Comendador.RESPEITO_MAXIMO)
