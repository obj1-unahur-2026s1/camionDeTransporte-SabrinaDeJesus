object knightRider {
    method peso() = 500
    method nivelDePeligrosidad() = 10
    method bultos() = 1
    method consecuenciaDeLaCarga() { }
}
object bumblebee {
    var formaActual = auto

    method bultos() = 2
    method cambiarForma(forma) { formaActual = forma }
    method peso() = 800
    method nivelDePeligrosidad() = formaActual.peligrosidad()
    method consecuenciaDeLaCarga() { formaActual = robot }
}
object auto {
    method peligrosidad() = 15
}
object robot{
    method peligrosidad() = 30
}
object paqueteDeLadrillos {
    var cantidadDeLadrillos = 10

    method peso() = 2 * cantidadDeLadrillos
    method nivelDePeligrosidad() = 2
    method cambiarCantidad(cantidad) { cantidadDeLadrillos = cantidad }
    method bultos() = if (cantidadDeLadrillos <= 100) 1 else if (cantidadDeLadrillos.between(101, 300)) 2 else 3
    method consecuenciaDeLaCarga() { cantidadDeLadrillos += 12 }
}
object arena {
    var property peso = 10
    
    method nivelDePeligrosidad() = 1
    method bultos() = 1
    method consecuenciaDeLaCarga() { peso -= 10}
}
object bateria {
  var estaConMisiles = false

  method peso() = if (estaConMisiles) 300 else 200
  method nivelDePeligrosidad() = if (estaConMisiles) 100 else 0
  method cargarYDescargarMisiles() { estaConMisiles = !estaConMisiles}
  method bultos() = if (estaConMisiles) 2 else 1
  method consecuenciaDeLaCarga() { estaConMisiles = true }
}
object contenedor {
  const cosasContenidas = []

  method peso() = 100 + self.pesoDeCosasContenidas()
  method pesoDeCosasContenidas() = cosasContenidas.sum({ c => c.peso() })
  method nivelDePeligrosidad() = if (not cosasContenidas.isEmpty()) self.cosaContenidaMasPeligrosa().nivelDePeligrosidad() else 0
  method cosaContenidaMasPeligrosa() = cosasContenidas.max({ c => c.nivelDePeligrosidad() })
  method bultos() = 1 + self.bultosDeCosasContenidas()
  method bultosDeCosasContenidas() = cosasContenidas.sum({ c => c.bultos()})

  method consecuenciaDeLaCarga() { cosasContenidas.forEach({ c => c.consecuenciaDeLaCarga() }) }
  method meterElementos(listaDeElementos) { cosasContenidas.addAll(listaDeElementos) } 
}
object  residuos {
    var property peso = 10

    method nivelDePeligrosidad() = 200
    method bultos() = 1
    method consecuenciaDeLaCarga() { peso += 15 }
}
object embalaje {
    var cosaQueEnvuelve = residuos
    
    method bultos() = 2
    method peso() = cosaQueEnvuelve.peso()
    method nivelDePeligrosidad() = cosaQueEnvuelve.nivelDePeligrosidad() * 0.5
    method cambiarLoQueEnvuelve(nuevaCosa) { cosaQueEnvuelve = nuevaCosa }
    method consecuenciaDeLaCarga() { }
}