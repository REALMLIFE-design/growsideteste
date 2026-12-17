extends RefCounted
class_name BanqueteDoSet

## O banquete do set: churrasco no quintal, todo mundo da equipe
## convocado. R$40 por cabeca, e cada servidor sobe um ponto de
## vinculo na hora — quem come da mao do chefe trabalha com vontade.

const CUSTO_POR_CABECA := 40

static var banquetes := 0

static func custo() -> int:
	return Gangue.contratados.size() * CUSTO_POR_CABECA

static func servir() -> bool:
	if Gangue.contratados.is_empty():
		return false
	if not Grana.gastar(custo()):
		return false
	for nome in Gangue.contratados:
		Vinculos.subir(str(nome))
	for _extra in range(EngradadoDaBanca.vinculo_extra()):
		for nome in Gangue.contratados:
			Vinculos.subir(str(nome))
	banquetes += 1
	return true
