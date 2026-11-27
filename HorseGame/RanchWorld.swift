import SpriteKit

/// Emerald Pasture with painterly depth layers (B9 deep rewrite).
/// No Minecraft checker tiles — large meadow planes + atmospheric hills.
enum RanchWorld {
    static let worldSize = CGSize(width: 3800, height: 2200)

    @discardableResult
    static func build(into parent: SKNode, farmName: String, weathered: Double, lawnHeight: Double = 0.85) -> SKNode {
        let root = SKNode()
        root.name = "ranch"
        parent.addChild(root)

        // --- Depth: sky → haze hills → meadow planes ---
        let skyWash = SKSpriteNode(
            texture: PainterlySprites.skyWash(),
            size: CGSize(width: worldSize.width, height: worldSize.height * 0.58)
        )
        skyWash.position = CGPoint(x: worldSize.width / 2, y: worldSize.height * 0.72)
        skyWash.zPosition = GraphicsEngine.Depth.sky.rawValue
        skyWash.texture?.filteringMode = .linear
        root.addChild(skyWash)

        let skyBot = SKSpriteNode(color: Theme.skyBottom, size: CGSize(width: worldSize.width, height: worldSize.height * 0.38))
        skyBot.position = CGPoint(x: worldSize.width / 2, y: worldSize.height * 0.36)
        skyBot.zPosition = GraphicsEngine.Depth.sky.rawValue + 1
        root.addChild(skyBot)

        let hills = GraphicsEngine.makeHillBand(worldSize: worldSize)
        root.addChild(hills)

        let meadow = GraphicsEngine.makeMeadowPlane(worldSize: worldSize)
        root.addChild(meadow)

        // Soft lawn tint overlay near house (not a tile grid)
        let lawn = SKSpriteNode(
            texture: TextureFactory.meadowAtlas(seed: 7),
            size: CGSize(width: 460, height: 340)
        )
        lawn.name = "lawnTile"
        lawn.position = WorldPlace.lawn.point
        lawn.zPosition = GraphicsEngine.Depth.meadow.rawValue + 2
        lawn.alpha = 0.55 + 0.25 * lawnHeight
        lawn.color = lawnHeight > 0.6 ? Theme.grassDark : Theme.grassLight
        lawn.colorBlendFactor = 0.18
        GraphicsEngine.applyMaterial(lawn, lit: true, softEdge: false, meadow: true)
        root.addChild(lawn)
        // Soft lawn edge flower fringe (Horse Tales garden rim)
        for i in 0..<8 {
            let fringe = SKSpriteNode(texture: PainterlySprites.bush(seed: 70 + i), size: CGSize(width: 34 + CGFloat(i % 3) * 6, height: 22 + CGFloat(i % 2) * 4))
            fringe.position = CGPoint(
                x: WorldPlace.lawn.point.x - 180 + CGFloat(i) * 52,
                y: WorldPlace.lawn.point.y - 120 + CGFloat(i % 2) * 8
            )
            fringe.zPosition = GraphicsEngine.Depth.propsFar.rawValue
            fringe.alpha = 0.90
            GraphicsEngine.applyMaterial(fringe)
            root.addChild(fringe)
        }

        // Soft roads
        addRoad(root, from: WorldPlace.house.point, to: WorldPlace.barn.point)
        addRoad(root, from: WorldPlace.barn.point, to: WorldPlace.pasture.point)
        addRoad(root, from: WorldPlace.barn.point, to: WorldPlace.townPlaza.point)
        addRoad(root, from: WorldPlace.pasture.point, to: WorldPlace.jumpArena.point)
        addRoad(root, from: WorldPlace.jumpArena.point, to: WorldPlace.raceTrack.point)

        let barn = SKSpriteNode(texture: PainterlySprites.barn(), size: CGSize(width: 318, height: 232))
        barn.position = WorldPlace.barn.point
        barn.zPosition = GraphicsEngine.Depth.props.rawValue
        barn.color = SKColor(white: 0.55, alpha: 1)
        barn.colorBlendFactor = 0.20 * weathered
        GraphicsEngine.applyMaterial(barn)
        barn.shadowCastBitMask = GraphicsEngine.lightCategory
        root.addChild(barn)

        // Soft stall-row props along barn front (Horse Tales aisle cue)
        for i in 0..<5 {
            let rail = SKSpriteNode(texture: PainterlySprites.fenceRail(), size: CGSize(width: 42, height: 10))
            rail.position = CGPoint(
                x: WorldPlace.barn.point.x - 100 + CGFloat(i) * 44,
                y: WorldPlace.barn.point.y - 78
            )
            rail.zPosition = GraphicsEngine.Depth.propsFar.rawValue
            GraphicsEngine.applyMaterial(rail)
            root.addChild(rail)
            let hay = SKSpriteNode(texture: PainterlySprites.debris(seed: 30 + i), size: CGSize(width: 22, height: 14))
            hay.position = CGPoint(x: rail.position.x, y: rail.position.y - 10)
            hay.zPosition = GraphicsEngine.Depth.propsFar.rawValue + 1
            GraphicsEngine.applyMaterial(hay)
            root.addChild(hay)
            // Soft stall post
            let post = SKSpriteNode(
                texture: TextureFactory.softRect(
                    color: SKColor(red: 0.48, green: 0.36, blue: 0.22, alpha: 1),
                    size: CGSize(width: 10, height: 28),
                    corner: 3,
                    key: "stall-post-v1"
                ),
                size: CGSize(width: 6, height: 18)
            )
            post.position = CGPoint(x: rail.position.x - 16, y: rail.position.y + 6)
            post.zPosition = GraphicsEngine.Depth.propsFar.rawValue
            GraphicsEngine.applyMaterial(post)
            root.addChild(post)
        }
        // Soft aisle water bucket
        let aisleBucket = SKSpriteNode(
            texture: TextureFactory.circle(
                color: SKColor(red: 0.55, green: 0.58, blue: 0.52, alpha: 1),
                diameter: 28,
                key: "aisle-bucket-v1"
            ),
            size: CGSize(width: 16, height: 14)
        )
        aisleBucket.position = CGPoint(x: WorldPlace.barn.point.x + 70, y: WorldPlace.barn.point.y - 92)
        aisleBucket.zPosition = GraphicsEngine.Depth.propsFar.rawValue + 1
        GraphicsEngine.applyMaterial(aisleBucket)
        root.addChild(aisleBucket)

        let sign = SKLabelNode(fontNamed: "AvenirNext-DemiBold")
        sign.text = farmName
        sign.fontSize = 15
        sign.fontColor = Theme.hudInk
        sign.position = CGPoint(x: WorldPlace.barn.point.x, y: WorldPlace.barn.point.y + 120)
        sign.zPosition = GraphicsEngine.Depth.props.rawValue + 1
        root.addChild(sign)

        let house = SKSpriteNode(texture: PainterlySprites.house(), size: CGSize(width: 206, height: 158))
        house.position = WorldPlace.house.point
        house.zPosition = GraphicsEngine.Depth.props.rawValue
        GraphicsEngine.applyMaterial(house)
        house.shadowCastBitMask = GraphicsEngine.lightCategory
        root.addChild(house)

        if weathered > 0.15 {
            let debrisCount = Int(4 + weathered * 8)
            for i in 0..<debrisCount {
                let d = SKSpriteNode(texture: PainterlySprites.debris(seed: i), size: CGSize(width: 24 + CGFloat(i % 3) * 6, height: 15))
                let base = i % 2 == 0 ? WorldPlace.house.point : WorldPlace.barn.point
                d.position = CGPoint(
                    x: base.x + CGFloat((i * 37) % 160) - 70,
                    y: base.y - 50 - CGFloat((i * 19) % 40)
                )
                d.zRotation = CGFloat(i) * 0.4
                d.zPosition = GraphicsEngine.Depth.propsFar.rawValue
                d.alpha = 0.78 + 0.18 * weathered
                d.name = "debris"
                GraphicsEngine.applyMaterial(d, lit: true, softEdge: true)
                root.addChild(d)
            }
        }

        let jumpArena = WorldPlace.jumpArena.point
        for i in 0..<4 {
            let fence = SKSpriteNode(texture: PainterlySprites.jumpFence(), size: CGSize(width: 72, height: 46))
            fence.position = CGPoint(x: jumpArena.x - 60 + CGFloat(i) * 40, y: jumpArena.y - 12 + CGFloat(i % 2) * 10)
            fence.zPosition = GraphicsEngine.Depth.propsFar.rawValue
            GraphicsEngine.applyMaterial(fence)
            root.addChild(fence)
        }
        let homeJump = CGPoint(x: WorldPlace.pasture.point.x - 80, y: WorldPlace.pasture.point.y - 40)
        for i in 0..<3 {
            let fence = SKSpriteNode(texture: PainterlySprites.jumpFence(), size: CGSize(width: 60, height: 40))
            fence.position = CGPoint(x: homeJump.x + CGFloat(i) * 34, y: homeJump.y + CGFloat(i % 2) * 6)
            fence.zPosition = GraphicsEngine.Depth.propsFar.rawValue
            fence.name = "homeJump"
            GraphicsEngine.applyMaterial(fence)
            root.addChild(fence)
        }

        let beach = SKSpriteNode(
            texture: PainterlySprites.beachShore(),
            size: CGSize(width: 340, height: 118)
        )
        beach.position = WorldPlace.beach.point
        beach.zPosition = GraphicsEngine.Depth.meadow.rawValue + 3
        GraphicsEngine.applyMaterial(beach)
        root.addChild(beach)

        let surf = SKSpriteNode(
            texture: PainterlySprites.surfStrip(),
            size: CGSize(width: 340, height: 52)
        )
        surf.position = CGPoint(x: WorldPlace.beach.point.x, y: WorldPlace.beach.point.y - 48)
        surf.zPosition = GraphicsEngine.Depth.meadow.rawValue + 4
        GraphicsEngine.applyMaterial(surf)
        root.addChild(surf)
        // Soft beach debris / driftwood clusters
        for i in 0..<4 {
            let scrap = SKSpriteNode(texture: PainterlySprites.debris(seed: 80 + i), size: CGSize(width: 26 + CGFloat(i % 2) * 8, height: 14 + CGFloat(i % 2) * 4))
            scrap.position = CGPoint(
                x: WorldPlace.beach.point.x - 90 + CGFloat(i) * 55,
                y: WorldPlace.beach.point.y + 18 + CGFloat(i % 2) * 10
            )
            scrap.zPosition = GraphicsEngine.Depth.propsFar.rawValue
            scrap.alpha = 0.88
            GraphicsEngine.applyMaterial(scrap)
            root.addChild(scrap)
        }
        // Soft dune grass tufts
        for i in 0..<3 {
            let tuft = SKSpriteNode(texture: PainterlySprites.bush(seed: 90 + i), size: CGSize(width: 32, height: 22))
            tuft.position = CGPoint(
                x: WorldPlace.beach.point.x - 70 + CGFloat(i) * 70,
                y: WorldPlace.beach.point.y + 40
            )
            tuft.zPosition = GraphicsEngine.Depth.propsFar.rawValue
            GraphicsEngine.applyMaterial(tuft)
            root.addChild(tuft)
        }

        for i in 0..<3 {
            let ang = CGFloat(i) * (.pi * 2 / 3)
            let barrel = SKSpriteNode(texture: PainterlySprites.barrel(), size: CGSize(width: 34, height: 38))
            barrel.position = CGPoint(
                x: WorldPlace.barrelArena.point.x + cos(ang) * 48,
                y: WorldPlace.barrelArena.point.y + sin(ang) * 32
            )
            barrel.zPosition = GraphicsEngine.Depth.propsFar.rawValue
            GraphicsEngine.applyMaterial(barrel)
            root.addChild(barrel)
            // Soft entry cone marker (cream/terracotta — ranch, not neon)
            let cone = SKSpriteNode(
                texture: TextureFactory.softRect(
                    color: i == 0
                        ? SKColor(red: 0.88, green: 0.72, blue: 0.42, alpha: 1)
                        : SKColor(red: 0.78, green: 0.42, blue: 0.28, alpha: 1),
                    size: CGSize(width: 16, height: 22),
                    corner: 6,
                    key: "barrel-cone-v2-\(i)"
                ),
                size: CGSize(width: 12, height: 16)
            )
            cone.position = CGPoint(x: barrel.position.x, y: barrel.position.y + 30)
            cone.zPosition = GraphicsEngine.Depth.propsFar.rawValue + 1
            GraphicsEngine.applyMaterial(cone)
            root.addChild(cone)
            let tip = SKSpriteNode(
                texture: TextureFactory.softRect(
                    color: SKColor(red: 0.95, green: 0.90, blue: 0.78, alpha: 1),
                    size: CGSize(width: 10, height: 8),
                    corner: 3,
                    key: "barrel-cone-tip-v1"
                ),
                size: CGSize(width: 6, height: 4)
            )
            tip.position = CGPoint(x: cone.position.x, y: cone.position.y + 9)
            tip.zPosition = GraphicsEngine.Depth.propsFar.rawValue + 2
            GraphicsEngine.applyMaterial(tip)
            root.addChild(tip)
        }

        let pond = SKSpriteNode(
            texture: PainterlySprites.pond(),
            size: CGSize(width: 138, height: 88)
        )
        pond.position = WorldPlace.washRack.point
        pond.zPosition = GraphicsEngine.Depth.meadow.rawValue + 3
        GraphicsEngine.applyMaterial(pond)
        root.addChild(pond)
        // Wash-rack bucket + brush block props
        let bucket = SKSpriteNode(texture: PainterlySprites.barrel(), size: CGSize(width: 22, height: 26))
        bucket.position = CGPoint(x: WorldPlace.washRack.point.x + 55, y: WorldPlace.washRack.point.y - 10)
        bucket.zPosition = GraphicsEngine.Depth.propsFar.rawValue
        GraphicsEngine.applyMaterial(bucket)
        root.addChild(bucket)
        let brushBlock = SKSpriteNode(texture: PainterlySprites.debris(seed: 50), size: CGSize(width: 28, height: 16))
        brushBlock.position = CGPoint(x: WorldPlace.washRack.point.x - 50, y: WorldPlace.washRack.point.y - 18)
        brushBlock.zPosition = GraphicsEngine.Depth.propsFar.rawValue
        GraphicsEngine.applyMaterial(brushBlock)
        root.addChild(brushBlock)
        // Soft care bench (brush / clothes hub read)
        let bench = SKSpriteNode(
            texture: TextureFactory.softRect(
                color: SKColor(red: 0.58, green: 0.42, blue: 0.26, alpha: 1),
                size: CGSize(width: 64, height: 20),
                corner: 6,
                key: "care-bench-v4"
            ),
            size: CGSize(width: 60, height: 18)
        )
        bench.position = CGPoint(x: WorldPlace.washRack.point.x - 10, y: WorldPlace.washRack.point.y - 42)
        bench.zPosition = GraphicsEngine.Depth.propsFar.rawValue
        GraphicsEngine.applyMaterial(bench)
        root.addChild(bench)
        // Soft bench grain lip
        let benchLip = SKSpriteNode(
            texture: TextureFactory.softRect(
                color: SKColor(red: 0.72, green: 0.58, blue: 0.38, alpha: 0.55),
                size: CGSize(width: 56, height: 5),
                corner: 2,
                key: "care-bench-lip-v1"
            ),
            size: CGSize(width: 50, height: 3)
        )
        benchLip.position = CGPoint(x: bench.position.x, y: bench.position.y + 6)
        benchLip.zPosition = GraphicsEngine.Depth.propsFar.rawValue + 0.5
        GraphicsEngine.applyMaterial(benchLip)
        root.addChild(benchLip)
        // Soft bench legs
        for side in [-1.0, 1.0] as [CGFloat] {
            let leg = SKSpriteNode(
                texture: TextureFactory.softRect(
                    color: SKColor(red: 0.42, green: 0.30, blue: 0.18, alpha: 1),
                    size: CGSize(width: 10, height: 18),
                    corner: 3,
                    key: "care-bench-leg-v3"
                ),
                size: CGSize(width: 6.5, height: 12)
            )
            leg.position = CGPoint(x: bench.position.x + side * 21, y: bench.position.y - 12)
            leg.zPosition = GraphicsEngine.Depth.propsFar.rawValue - 0.5
            GraphicsEngine.applyMaterial(leg)
            root.addChild(leg)
        }
        let towel = SKSpriteNode(
            texture: TextureFactory.softRect(
                color: SKColor(red: 0.94, green: 0.90, blue: 0.80, alpha: 1),
                size: CGSize(width: 28, height: 16),
                corner: 4,
                key: "care-towel-v4"
            ),
            size: CGSize(width: 25, height: 14)
        )
        towel.position = CGPoint(x: bench.position.x + 10, y: bench.position.y + 12)
        towel.zPosition = GraphicsEngine.Depth.propsFar.rawValue + 1
        GraphicsEngine.applyMaterial(towel)
        root.addChild(towel)
        // Soft folded towel lip
        let towelFold = SKSpriteNode(
            texture: TextureFactory.softRect(
                color: SKColor(red: 0.82, green: 0.76, blue: 0.64, alpha: 1),
                size: CGSize(width: 24, height: 6),
                corner: 2,
                key: "care-towel-fold-v2"
            ),
            size: CGSize(width: 21, height: 4.5)
        )
        towelFold.position = CGPoint(x: towel.position.x, y: towel.position.y - 4)
        towelFold.zPosition = GraphicsEngine.Depth.propsFar.rawValue + 1.5
        GraphicsEngine.applyMaterial(towelFold)
        root.addChild(towelFold)
        // Soft brush handle on bench
        let brush = SKSpriteNode(
            texture: TextureFactory.softRect(
                color: SKColor(red: 0.72, green: 0.50, blue: 0.28, alpha: 1),
                size: CGSize(width: 20, height: 8),
                corner: 3,
                key: "care-brush-v3"
            ),
            size: CGSize(width: 18, height: 6.5)
        )
        brush.position = CGPoint(x: bench.position.x - 14, y: bench.position.y + 10)
        brush.zPosition = GraphicsEngine.Depth.propsFar.rawValue + 1
        GraphicsEngine.applyMaterial(brush)
        root.addChild(brush)
        // Soft brush bristle tip
        let bristle = SKSpriteNode(
            texture: TextureFactory.softRect(
                color: SKColor(red: 0.85, green: 0.78, blue: 0.62, alpha: 1),
                size: CGSize(width: 10, height: 6),
                corner: 2,
                key: "care-brush-tip-v1"
            ),
            size: CGSize(width: 7, height: 4)
        )
        bristle.position = CGPoint(x: brush.position.x + 8, y: brush.position.y)
        bristle.zPosition = GraphicsEngine.Depth.propsFar.rawValue + 1.2
        GraphicsEngine.applyMaterial(bristle)
        root.addChild(bristle)
        // Soft curry comb disc
        let curry = SKSpriteNode(
            texture: TextureFactory.circle(
                color: SKColor(red: 0.35, green: 0.55, blue: 0.48, alpha: 1),
                diameter: 18,
                key: "care-curry-v2"
            ),
            size: CGSize(width: 11, height: 11)
        )
        curry.position = CGPoint(x: bench.position.x - 2, y: bench.position.y + 11)
        curry.zPosition = GraphicsEngine.Depth.propsFar.rawValue + 1
        GraphicsEngine.applyMaterial(curry)
        root.addChild(curry)
        // Soft soap bottle
        let soap = SKSpriteNode(
            texture: TextureFactory.softRect(
                color: SKColor(red: 0.55, green: 0.72, blue: 0.86, alpha: 1),
                size: CGSize(width: 12, height: 20),
                corner: 4,
                key: "care-soap-v2"
            ),
            size: CGSize(width: 7.5, height: 13)
        )
        soap.position = CGPoint(x: bench.position.x + 24, y: bench.position.y + 13)
        soap.zPosition = GraphicsEngine.Depth.propsFar.rawValue + 1
        GraphicsEngine.applyMaterial(soap)
        root.addChild(soap)
        // Soft soap cap
        let soapCap = SKSpriteNode(
            texture: TextureFactory.softRect(
                color: SKColor(red: 0.92, green: 0.94, blue: 0.96, alpha: 1),
                size: CGSize(width: 10, height: 6),
                corner: 2,
                key: "care-soap-cap-v1"
            ),
            size: CGSize(width: 6, height: 3)
        )
        soapCap.position = CGPoint(x: soap.position.x, y: soap.position.y + 8)
        soapCap.zPosition = GraphicsEngine.Depth.propsFar.rawValue + 1.2
        GraphicsEngine.applyMaterial(soapCap)
        root.addChild(soapCap)

        let well = SKSpriteNode(
            texture: PainterlySprites.well(),
            size: CGSize(width: 58, height: 68)
        )
        well.position = WorldPlace.well.point
        well.zPosition = GraphicsEngine.Depth.props.rawValue
        GraphicsEngine.applyMaterial(well)
        well.shadowCastBitMask = GraphicsEngine.lightCategory
        root.addChild(well)

        // Push mower parked at lawn (Mark’s tool — visual hub cue)
        let mower = SKSpriteNode(texture: PainterlySprites.mower(), size: CGSize(width: 48, height: 30))
        mower.position = CGPoint(x: WorldPlace.lawn.point.x + 40, y: WorldPlace.lawn.point.y - 20)
        mower.zPosition = GraphicsEngine.Depth.propsFar.rawValue
        GraphicsEngine.applyMaterial(mower)
        root.addChild(mower)

        // Horse trailer near Mark’s / barn road (travel landmark)
        let trailer = SKSpriteNode(texture: PainterlySprites.trailer(), size: CGSize(width: 118, height: 64))
        trailer.position = CGPoint(x: WorldPlace.markEquipment.point.x - 70, y: WorldPlace.markEquipment.point.y - 55)
        trailer.zPosition = GraphicsEngine.Depth.props.rawValue
        GraphicsEngine.applyMaterial(trailer)
        trailer.shadowCastBitMask = GraphicsEngine.lightCategory
        root.addChild(trailer)

        for place in WorldPlace.allCases where place.isShop || place == .townPlaza {
            let b = SKSpriteNode(
                texture: PainterlySprites.shopFront(seed: place.rawValue),
                size: CGSize(width: 124, height: 96)
            )
            b.position = place.point
            b.zPosition = GraphicsEngine.Depth.props.rawValue
            GraphicsEngine.applyMaterial(b)
            b.shadowCastBitMask = GraphicsEngine.lightCategory
            root.addChild(b)
        }

        for place in [WorldPlace.jumpArena, .dressageArena, .barrelArena] {
            let ring = SKSpriteNode(texture: PainterlySprites.arenaRing(), size: CGSize(width: 220, height: 140))
            ring.position = place.point
            ring.zPosition = GraphicsEngine.Depth.path.rawValue
            GraphicsEngine.applyMaterial(ring, lit: true, softEdge: true)
            root.addChild(ring)
            // Soft sand footing wash inside ring
            let footing = SKSpriteNode(
                texture: TextureFactory.softPath(length: 120, width: 40),
                size: CGSize(width: 150, height: 90)
            )
            footing.position = place.point
            footing.zPosition = GraphicsEngine.Depth.path.rawValue + 0.5
            footing.alpha = 0.40
            GraphicsEngine.applyMaterial(footing)
            root.addChild(footing)
        }
        // Race track: elongated oval footing (Horse Tales gallop oval)
        let race = SKSpriteNode(texture: PainterlySprites.arenaRing(), size: CGSize(width: 292, height: 134))
        race.position = WorldPlace.raceTrack.point
        race.zPosition = GraphicsEngine.Depth.path.rawValue
        GraphicsEngine.applyMaterial(race, lit: true, softEdge: true)
        root.addChild(race)
        // Soft inner dirt ribbon
        let raceInner = SKSpriteNode(
            texture: TextureFactory.softPath(length: 160, width: 40),
            size: CGSize(width: 200, height: 70)
        )
        raceInner.position = WorldPlace.raceTrack.point
        raceInner.zPosition = GraphicsEngine.Depth.path.rawValue + 0.5
        raceInner.alpha = 0.55
        GraphicsEngine.applyMaterial(raceInner)
        root.addChild(raceInner)
        // Soft start-gate posts + rail
        for side in [-1.0, 1.0] as [CGFloat] {
            let post = SKSpriteNode(texture: PainterlySprites.fenceRail(), size: CGSize(width: 18, height: 36))
            post.zRotation = .pi / 2
            post.position = CGPoint(x: WorldPlace.raceTrack.point.x + side * 118, y: WorldPlace.raceTrack.point.y - 42)
            post.zPosition = GraphicsEngine.Depth.propsFar.rawValue
            GraphicsEngine.applyMaterial(post)
            root.addChild(post)
        }
        let gateRail = SKSpriteNode(texture: PainterlySprites.fenceRail(), size: CGSize(width: 220, height: 10))
        gateRail.position = CGPoint(x: WorldPlace.raceTrack.point.x, y: WorldPlace.raceTrack.point.y - 42)
        gateRail.zPosition = GraphicsEngine.Depth.propsFar.rawValue
        GraphicsEngine.applyMaterial(gateRail)
        root.addChild(gateRail)
        // Dressage letters (A · C · E · B — Horse Tales arena read)
        let dressage = WorldPlace.dressageArena.point
        let letters: [(String, CGFloat, CGFloat)] = [
            ("A", 0, -58), ("C", 0, 58), ("E", -78, 0), ("B", 78, 0)
        ]
        for (ch, ox, oy) in letters {
            let post = SKSpriteNode(texture: PainterlySprites.fenceRail(), size: CGSize(width: 12, height: 28))
            post.zRotation = .pi / 2
            post.position = CGPoint(x: dressage.x + ox, y: dressage.y + oy - 6)
            post.zPosition = GraphicsEngine.Depth.propsFar.rawValue + 1
            GraphicsEngine.applyMaterial(post)
            root.addChild(post)
            let lab = SKLabelNode(fontNamed: "AvenirNext-Bold")
            lab.text = ch
            lab.fontSize = 14
            lab.fontColor = Theme.hudInk
            lab.verticalAlignmentMode = .center
            lab.horizontalAlignmentMode = .center
            lab.position = CGPoint(x: dressage.x + ox, y: dressage.y + oy + 10)
            lab.zPosition = GraphicsEngine.Depth.propsFar.rawValue + 2
            let plate = SKShapeNode(circleOfRadius: 12)
            plate.fillColor = Theme.barnTrim.withAlphaComponent(0.90)
            plate.strokeColor = Theme.fence.withAlphaComponent(0.60)
            plate.lineWidth = 1.4
            plate.zPosition = -1
            lab.addChild(plate)
            // Soft plate lip
            let lip = SKShapeNode(circleOfRadius: 9)
            lip.fillColor = SKColor(red: 1.0, green: 0.98, blue: 0.92, alpha: 0.18)
            lip.strokeColor = .clear
            lip.zPosition = -0.5
            lab.addChild(lip)
            root.addChild(lab)
        }
        // Town plaza fountain / planter cue
        let plaza = WorldPlace.townPlaza.point
        let fountain = SKSpriteNode(texture: PainterlySprites.pond(size: CGSize(width: 120, height: 120)), size: CGSize(width: 56, height: 40))
        fountain.position = plaza
        fountain.zPosition = GraphicsEngine.Depth.meadow.rawValue + 4
        GraphicsEngine.applyMaterial(fountain)
        root.addChild(fountain)
        for i in 0..<4 {
            let planter = SKSpriteNode(texture: PainterlySprites.bush(seed: 60 + i), size: CGSize(width: 28, height: 20))
            let ang = CGFloat(i) * (.pi / 2)
            planter.position = CGPoint(x: plaza.x + cos(ang) * 48, y: plaza.y + sin(ang) * 32)
            planter.zPosition = GraphicsEngine.Depth.propsFar.rawValue
            GraphicsEngine.applyMaterial(planter)
            root.addChild(planter)
        }

        let treeSpots = [
            CGPoint(x: 300, y: 700), CGPoint(x: 1700, y: 1300), CGPoint(x: 3100, y: 900),
            CGPoint(x: 3500, y: 1500), CGPoint(x: 900, y: 400), WorldPlace.forest.point,
            // Dense forest pocket (Horse Tales woods mass)
            CGPoint(x: WorldPlace.forest.point.x - 80, y: WorldPlace.forest.point.y + 60),
            CGPoint(x: WorldPlace.forest.point.x + 70, y: WorldPlace.forest.point.y - 40),
            CGPoint(x: WorldPlace.forest.point.x + 40, y: WorldPlace.forest.point.y + 90),
            CGPoint(x: WorldPlace.forest.point.x - 50, y: WorldPlace.forest.point.y - 70),
            CGPoint(x: WorldPlace.forest.point.x + 120, y: WorldPlace.forest.point.y + 20),
            CGPoint(x: WorldPlace.forest.point.x - 120, y: WorldPlace.forest.point.y + 10),
            CGPoint(x: WorldPlace.forest.point.x + 20, y: WorldPlace.forest.point.y - 100),
            CGPoint(x: WorldPlace.forest.point.x + 90, y: WorldPlace.forest.point.y + 50),
            // Wild meadow fringe trees
            CGPoint(x: WorldPlace.wildMeadow.point.x - 100, y: WorldPlace.wildMeadow.point.y + 40),
            CGPoint(x: WorldPlace.wildMeadow.point.x + 90, y: WorldPlace.wildMeadow.point.y - 50),
            CGPoint(x: WorldPlace.wildMeadow.point.x - 40, y: WorldPlace.wildMeadow.point.y + 80),
            CGPoint(x: WorldPlace.wildMeadow.point.x + 130, y: WorldPlace.wildMeadow.point.y + 20)
        ]
        for (i, p) in treeSpots.enumerated() {
            let scale: CGFloat = i >= 6 ? 0.92 + CGFloat(i % 3) * 0.08 : 1.0
            let c = SKSpriteNode(texture: PainterlySprites.tree(seed: i), size: CGSize(width: 116 * scale, height: 142 * scale))
            c.position = p
            c.zPosition = GraphicsEngine.Depth.props.rawValue
            GraphicsEngine.applyMaterial(c)
            c.shadowCastBitMask = GraphicsEngine.lightCategory
            root.addChild(c)
        }
        for i in 0..<4 {
            let apple = SKSpriteNode(texture: PainterlySprites.tree(seed: 10 + i), size: CGSize(width: 86, height: 106))
            apple.position = CGPoint(
                x: WorldPlace.orchard.point.x + CGFloat(i % 2) * 50 - 25,
                y: WorldPlace.orchard.point.y + CGFloat(i / 2) * 40 - 20
            )
            apple.zPosition = GraphicsEngine.Depth.props.rawValue
            GraphicsEngine.applyMaterial(apple)
            root.addChild(apple)
        }
        // Wild meadow flower dens (herb gather cue)
        for i in 0..<12 {
            let b = SKSpriteNode(texture: PainterlySprites.bush(seed: 40 + i), size: CGSize(width: 40 + CGFloat(i % 3) * 8, height: 28 + CGFloat(i % 2) * 6))
            b.position = CGPoint(
                x: WorldPlace.wildMeadow.point.x + CGFloat((i % 4) * 36) - 54,
                y: WorldPlace.wildMeadow.point.y + CGFloat(i / 4) * 28 - 28
            )
            b.zPosition = GraphicsEngine.Depth.propsFar.rawValue
            b.alpha = 0.90
            GraphicsEngine.applyMaterial(b)
            root.addChild(b)
        }

        let gp = WorldPlace.gardenPlots.point
        let bedTex = TextureFactory.softRect(
            color: SKColor(red: 0.46, green: 0.34, blue: 0.22, alpha: 1),
            size: CGSize(width: 36, height: 24),
            corner: 6,
            key: "garden-bed-v7"
        )
        for i in 0..<10 {
            let bed = SKSpriteNode(texture: bedTex, size: CGSize(width: 30, height: 20))
            bed.position = CGPoint(x: gp.x + CGFloat(i % 5) * 34 - 68, y: gp.y + CGFloat(i / 5) * 30 - 14)
            bed.zPosition = GraphicsEngine.Depth.propsFar.rawValue
            GraphicsEngine.applyMaterial(bed)
            root.addChild(bed)
            let bloom = SKSpriteNode(texture: PainterlySprites.bush(seed: 20 + i), size: CGSize(width: 28, height: 20))
            bloom.position = CGPoint(x: bed.position.x, y: bed.position.y + 7)
            bloom.zPosition = GraphicsEngine.Depth.propsFar.rawValue + 1
            GraphicsEngine.applyMaterial(bloom)
            root.addChild(bloom)
        }
        // Soft garden path between beds
        let gardenPath = SKSpriteNode(
            texture: TextureFactory.softPath(length: 120, width: 28),
            size: CGSize(width: 150, height: 18)
        )
        gardenPath.position = CGPoint(x: gp.x, y: gp.y - 2)
        gardenPath.zPosition = GraphicsEngine.Depth.path.rawValue
        gardenPath.alpha = 0.70
        GraphicsEngine.applyMaterial(gardenPath)
        root.addChild(gardenPath)

        return root
    }

    static func refreshLawnTint(in parent: SKNode, lawnHeight: Double) {
        parent.enumerateChildNodes(withName: "//lawnTile") { node, _ in
            guard let sprite = node as? SKSpriteNode else { return }
            sprite.color = lawnHeight > 0.6 ? Theme.grassDark : Theme.grassLight
            sprite.colorBlendFactor = 0.15 + 0.2 * lawnHeight
            sprite.alpha = 0.55 + 0.25 * lawnHeight
        }
    }

    static func refreshDebris(in parent: SKNode, weathered: Double) {
        if weathered < 0.2 {
            parent.enumerateChildNodes(withName: "//debris") { node, _ in
                node.run(.sequence([.fadeOut(withDuration: 0.35), .removeFromParent()]))
            }
        }
    }

    private static func addRoad(_ root: SKNode, from: CGPoint, to: CGPoint) {
        let dx = to.x - from.x
        let dy = to.y - from.y
        let len = hypot(dx, dy)
        let mid = CGPoint(x: (from.x + to.x) / 2, y: (from.y + to.y) / 2)
        let rot = atan2(dy, dx)
        // Soft grass shoulders (Horse Tales road verge)
        let shoulder = SKSpriteNode(
            texture: TextureFactory.meadowAtlas(seed: 33),
            size: CGSize(width: len, height: 52)
        )
        shoulder.position = mid
        shoulder.zRotation = rot
        shoulder.zPosition = GraphicsEngine.Depth.path.rawValue - 0.5
        shoulder.alpha = 0.42
        shoulder.color = Theme.grassMid
        shoulder.colorBlendFactor = 0.22
        GraphicsEngine.applyMaterial(shoulder, lit: true, softEdge: false, meadow: true)
        root.addChild(shoulder)
        let road = SKSpriteNode(texture: TextureFactory.softPath(length: 160, width: 40), size: CGSize(width: len, height: 40))
        road.position = mid
        road.zRotation = rot
        road.zPosition = GraphicsEngine.Depth.path.rawValue
        road.alpha = 0.95
        GraphicsEngine.applyMaterial(road, lit: true, softEdge: true)
        root.addChild(road)
    }
}
