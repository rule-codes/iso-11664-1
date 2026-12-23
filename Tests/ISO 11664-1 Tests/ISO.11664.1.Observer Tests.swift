import ISO_11664_1
import Testing

@Suite
struct `ISO.11664.1.Observer Tests` {
    @Test
    func `the standard observer's luminosity at 555 nanometres is about 1`() {
        let observer = ISO.`11664`.`1`.Observer.analytic
        #expect(abs(observer.matching(at: 555).y - 1) < 0.01)
    }
}
