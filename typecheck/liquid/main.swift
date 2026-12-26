import Foundation

// A deleted gift must melt, touch the gifts below, stay inside the screen and be gone in two seconds.
for gifts in [1, 1, 12] {
    let width = 400
    let height = 640
    let sim = DeltaGramLiquidSim(width: width, height: height)
    sim.radius = 16.0
    for row in 0 ..< 5 {
        for column in 0 ..< 3 {
            let left = Float(9 + column * 131)
            let top = Float(9 + row * 149)
            sim.cards.append(DeltaGramLiquidSim.Card(left: left, top: top, right: left + 122.0, bottom: top + 140.0))
        }
    }
    let colors = [UInt32](repeating: 0xFF3388CC, count: 30 * 35)
    for i in 0 ..< gifts {
        sim.add(colors: colors, width: 30, height: 35, left: sim.cards[i].left, top: sim.cards[i].top)
    }
    let started = sim.count
    let pixels = UnsafeMutablePointer<UInt32>.allocate(capacity: width * height)
    pixels.initialize(repeating: 0, count: width * height)
    var frames = 0
    var worst = 0.0
    var outside = 0
    var touched = 0
    var more = true
    while more && frames < 600 {
        let start = Date()
        more = sim.step(1.0 / 60.0)
        sim.render(pixels)
        worst = max(worst, Date().timeIntervalSince(start) * 1000.0)
        frames += 1
        for i in 0 ..< sim.count {
            let (x, y) = sim.position(i)
            if !(x >= 0.0 && x <= Float(width) && y >= 0.0 && y <= Float(height)) {
                outside += 1
            }
            if sim.cards.contains(where: { abs(y - $0.top) < 0.05 && x > $0.left && x < $0.right }) {
                touched += 1
            }
        }
    }
    let left = (0 ..< width * height).filter { pixels[$0] != 0 }.count
    print("gifts \(gifts) drops \(started) frames \(frames) worst \(worst) ms outside \(outside) touched \(touched) left \(left)")
    precondition(started > 0 && frames < 130 && outside == 0 && touched > 0 && left == 0)
}
