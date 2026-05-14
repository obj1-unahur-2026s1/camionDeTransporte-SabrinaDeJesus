object camion {
    const cosasCargadas = []

    method cargarCosa(cosa) { 
        cosasCargadas.add(cosa)
        cosa.consecuenciaDeLaCarga()
    }
    method descargarCosa(cosa) { cosasCargadas.remove(cosa) }
    method cargarCosas(listaDeCosas) { cosasCargadas.forEach({ c => self.cargarCosa(c) }) }

    method cantidadTotalDeBultos() = cosasCargadas.sum({ c => c.bultos() })
    method peso() = 1000 + cosasCargadas.sum({ c => c.peso() })
    method todosLosPesosSonPares() = cosasCargadas.all({ c => c.peso().even() })
    method hayAlgunaCargaQuePesa(peso) = cosasCargadas.any({ c => c.peso() == peso })
    method primeraCargaQueTieneNivelDePeligrosidadIgualA(peligrosidad) = cosasCargadas.findOrDefault({ c => c.nivelDePeligrosidad() == peligrosidad }, "No hay cosa")
    method estaExcedidoDePeso() = self.peso() > 2500
    method puedeCircularEnRuta(nivelMaximo) = !self.estaExcedidoDePeso() and self.cosasQueSuperanPeligrosidad(nivelMaximo).isEmpty()

    method cosasQueSuperanPeligrosidad(peligrosidad) = cosasCargadas.filter({ c => c.nivelDePeligrosidad() > peligrosidad })
    method cosasQueSuperanPeligrosidadDe(cosa) = self.cosasQueSuperanPeligrosidad(cosa.nivelDePEligrosidad())
    method algunaCargaPesaEntre(min, max) = cosasCargadas.any({ c => c.peso().between(min,max) })
    method cargaMasPesada() = cosasCargadas.max({ c => c.peso() })
}