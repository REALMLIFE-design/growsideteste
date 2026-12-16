extends Node
class_name EncomendaDaEquipe

## Encomenda da Equipe: manda um dos contratados vender 5 de brisa por
## conta propria e volta com 80% do precinho da rua em grana limpa.
## Negocio com risco embutido: se o Calor estiver alto, a blitz pode
## pegar o menino e a encomenda inteira vira apreensao. Equipe de
## qualidade nao resolve tudo; quem manda lê o clima antes de mandar.

const LOTE := 5
const FATOR_PRECO := 0.8
const PRECO_BASE_RUA := 20
const SEGUNDOS_DE_RUA := 60.0
const CALOR_DE_RISCO := 50.0
const CHANCE_BLITZ_COM_CALOR := 0.4
const CALOR_SE_BLITZ := 5.0

static var em_andamento := false
static var fim_msec := 0
static var resultado := ""

static func preco_prometido() -> int:
	# Fatia 127 (Fone do Pinho): com o fone, a encomenda negocia melhor.
	return int(LOTE * PRECO_BASE_RUA * FoneDoPinho.fator_preco())

static func mandar() -> bool:
	if em_andamento or Grana.brisa < LOTE or Gangue.contratados.is_empty():
		return false
	Grana.brisa -= LOTE
	em_andamento = true
	resultado = ""
	fim_msec = Time.get_ticks_msec() + int(BuzinaDoCorre.segundos_de_rua() * 1000.0) # Fatia 144: a buzina apressa o retorno
	return true

static func segundos_restantes() -> int:
	return maxi(0, (fim_msec - Time.get_ticks_msec()) / 1000)

func _process(_delta: float) -> void:
	if not em_andamento or Time.get_ticks_msec() < fim_msec:
		return
	em_andamento = false
	if Calor.nivel >= CALOR_DE_RISCO and randf() < CHANCE_BLITZ_COM_CALOR - ViseiraDoMenino.reducao_blitz(): # Fatia 206: a viseira espelha a blitz
		Calor.adicionar(CALOR_SE_BLITZ)
		resultado = "BLITZ pegou o menino. Encomenda inteira apreendida."
		return
	Grana.adicionar(preco_prometido())
	Grana.adicionar(GibaoDoFazendeiro.caixinha()) # Fatia 282: o gibão de couro rende a caixinha da fazenda
	Grana.adicionar(EstradaDaRoca.frete()) # Fatia 294: o atalho de terra rende o frete economizado
	Grana.adicionar(CapoteDoCaminhao.caixinha_capote()) # Fatia 457: o capote de lona rende a caixinha da carga seca
	Grana.adicionar(BarricaDaRoca.frete_garantido()) # Fatia 479: a barrica de madeira rende o frete da carga firme
	Grana.adicionar(PingenteDaVitrine.gorjeta_pingente()) # Fatia 509: o pingente rende a gorjeta do bom agouro da estrada
	Grana.adicionar(EstepeDaRoca.gorjeta_estepe()) # Fatia 524: o estepe rende a gorjeta da estrada sem susto
	Grana.adicionar(FitaGomada.gorjeta_fita()) # Fatia 537: a fita gomada rende a gorjeta do pacote que chegou sem abrir
	Grana.adicionar(FitaMetricaDaEncomenda.gorjeta_fita_metrica()) # Fatia 550: a fita metrica rende a gorjeta da medida que nao erra um centimetro
	resultado = "A equipe voltou: +%s na carteira." % Grana.formatar()
