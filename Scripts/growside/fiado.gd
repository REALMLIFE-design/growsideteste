extends Node
class_name FiadoDoCorredor

## Fiado do Corredor: o agiota da quebrada. Empresta dinheiro vivo na
## hora, cobra 25% em cima, com prazo. Pagou dentro do prazo, tranquilo.
## Passou do prazo, a divida cresce por minuto e chega uma hora que a
## cobranca vem: levam metade da brisa do bolso e o Calor sobe. Credito
## cresce com o nome do Nino na rua (total de vendas).

const EMPRESTIMO_BASE := 200
const JUROS := 1.25
const PRAZO_SEGUNDOS := 300.0
const VENDAS_POR_AMPLIACAO := 5
const AMPLIACAO_POR_VENDAS := 100
const CRESCIMENTO_ATRASO_MINUTO := 0.10
const COBRANCA_BRISA := 0.5
const COBRANCA_CALOR := 15.0
const TICK_COBRANCA := 60.0

static var divida := 0
static var principal := 0
static var venceu := false
static var vencimento_msec := 0
static var cobrancas := 0

var _tick_atraso := 0.0

static func limite() -> int:
	return EMPRESTIMO_BASE + (Clientela.total_vendas / FichaDoCorredor.vendas_por_ampliacao()) * AMPLIACAO_POR_VENDAS + FichaLimpa.limite_extra() # Fatia 145: a ficha sobe o limite mais rapido; Fatia 233: pagar em dia sobe o limite pra sempre

static func disponivel() -> int:
	return maxi(limite() - principal, 0)

static func pedir(valor: int) -> bool:
	if valor <= 0 or valor > disponivel() or principal > 0:
		return false
	principal = valor
	divida = int(valor * CadernetaDoFiado.fator_juros())
	venceu = false
	vencimento_msec = Time.get_ticks_msec() + int(RelogioDaVo.prazo_segundos() * 1000.0) # Fatia 141: o relógio da vó estica o prazo
	Grana.adicionar(valor)
	return true

static func em_atraso() -> bool:
	return principal > 0 and Time.get_ticks_msec() >= vencimento_msec

static func pagar() -> int:
	if divida <= 0 or Grana.grana < divida:
		return -1
	Grana.gastar(divida)
	Grana.adicionar(GavetaDoFiado.bonus_pagamento())
	FichaLimpa.subir_limite(not em_atraso()) # Fatia 233: pagamento em dia limpa a ficha e sobe o limite
	Grana.adicionar(BoletoDoAcordo.troco(not em_atraso())) # Fatia 273: o boleto em dia devolve troco
	Grana.adicionar(CaderninhoDeVeludo.caixinha_padaria()) # Fatia 319: o caderno de veludo rende a caixinha da padaria
	Grana.adicionar(TampinhaDoFiado.troquinho()) # Fatia 330: a tampinha do fiado rende troquinho em cada pagamento
	Grana.adicionar(CumbucaDoFiado.moeda_boa_vontade()) # Fatia 345: a cumbuca do balcão rende a moeda da boa vontade
	Grana.adicionar(NotinhaDoFiado.papel_carbonado()) # Fatia 365: a notinha carbonada rende o troquinho do papel em dia
	Grana.adicionar(MoedeiroDoBalcao.bonificacao_pagamento()) # Fatia 372: o moedeiro de lata rende a bonificação em cada quitação
	Grana.adicionar(CanetaDoFiado.gorjeta_riscar()) # Fatia 408: a caneta quatro cores rende a gorjeta do risco bonito
	Grana.adicionar(GrampoDoCaderno.gorjeta_grampo()) # Fatia 437: o grampo de bolha rende a gorjeta da folha que não voa
	Grana.adicionar(DobradiçaDoCaderno.gorjeta_dobradica()) # Fatia 453: a dobradiça de latão rende a gorjeta da capa firme
	Grana.adicionar(PapeleiraDoBalcao.gorjeta_papeleira()) # Fatia 472: a papeleira do balcão rende a gorjeta da papelada em dia
	Grana.adicionar(FitaDeCetim.gorjeta_fita()) # Fatia 491: a fita de cetim rende a gorjeta do papel bem amarrado
	Grana.adicionar(AlmofadaDoCarimbo.gorjeta_carimbo()) # Fatia 521: a almofada do carimbo rende a gorjeta do visto azul
	Grana.adicionar(PrateleiraDoFiado.gorjeta_prateleira()) # Fatia 534: a prateleira do fiado rende a gorjeta do mantimento à vista
	Grana.adicionar(SinetaDoFiado.gorjeta_sineta()) # Fatia 547: a sineta rende a gorjeta do fregues que chegou pra pagar
	var pago := divida
	divida = 0
	principal = 0
	venceu = false
	cobrancas = 0
	return pago

func _process(delta: float) -> void:
	if divida <= 0:
		return
	if not em_atraso():
		return
	venceu = true
	_tick_atraso += delta
	if _tick_atraso < TICK_COBRANCA:
		return
	_tick_atraso = 0.0
	divida = int(divida * (1.0 + BocaDoCorredor.crescimento_atraso()))
	divida = maxi(divida - BorrachaDoFiado.apagar(), 0) # Fatia 289: a borracha do caderninho apaga parte do atraso
	divida = maxi(divida - CaixaDoFiado.apagar_cobranca(), 0) # Fatia 308: a caixa de fósforo paga mais R$15 do atraso
	divida = maxi(divida - GibiDoFiado.abaixar(), 0) # Fatia 419: o gibizinho da esquina convence a boca a baixar a cobrança
	if Grana.brisa > 0 and not BocaDoCorredor.fechada:
		# Fatia 129 (Tapete da Porta): com o tapete, a cobrança leva menos brisa.
		var levada := maxi(int(Grana.brisa * TapeteDaPorta.fracao_cobranca()), 1)
		Grana.brisa -= levada
	Calor.adicionar(CadeadoDoFiado.calor_cobranca()) # Fatia 256: o cadeado na porta segura o susto da cobrança
	Grana.adicionar(RelogioDoFiado.indenizacao()) # Fatia 264: o penhor do relógio cobre o estrago da cobrança
	cobrancas += 1
