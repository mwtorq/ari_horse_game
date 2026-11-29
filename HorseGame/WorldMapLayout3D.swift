import CoreGraphics
import Foundation
import simd

/// Vast mainland world-map layout in meters (+X east, +Z south, ranch at origin).
/// Positions mirror the playable SoT `web-3d-game/src/game/world/layout.ts`
/// (`WORLD_HALF = 3600`, town hub r64 — never enlarge the town).
enum WorldMapLayout3D {
    static let worldHalf: Float = 3600
    /// Terrain mesh extends past the playable square so the mainland keeps going (drive from NYC).
    static let terrainHalf: Float = 4400
    static let townCenter = SIMD2<Float>(118, 12)
    static let townRadius: Float = 64
    static let racetrack = (center: SIMD2<Float>(-160, 620), rx: Float(52), rz: Float(28))
    static let bay = (center: SIMD2<Float>(-640, 1290), rx: Float(380), rz: Float(200))
    static let basin = (center: SIMD2<Float>(-2550, -3000), radius: Float(72))
    static let ponds: [(x: Float, z: Float, r: Float)] = [
        (-30, 42, 7), (520, -700, 38), (700, 120, 22), (-80, 900, 26),
        (-980, -400, 20), (1200, 980, 28), (-1200, 560, 22),
    ]

    /// Map position of every gameplay hub. Farm hubs sit on the home ranch (L.house / L.barn …),
    /// shops ring the town plaza, venues and gather spots use their SoT spokes.
    static func position(of place: WorldPlace) -> SIMD2<Float> {
        switch place {
        case .house: return SIMD2(-38, -22)
        case .barn: return SIMD2(0, -8)
        case .pasture: return SIMD2(-28, 9.5)
        case .washRack: return SIMD2(-7.4, -18.6)
        case .lawn: return SIMD2(-30, -6)
        case .well: return SIMD2(-7, 11)
        case .orchard: return SIMD2(28, -36)
        case .gardenPlots: return SIMD2(-46, -36)
        case .townPlaza: return townCenter
        case .maryTreats: return shopSpot(200)
        case .garyTack: return shopSpot(245)
        case .rayBoutique: return shopSpot(290)
        case .markEquipment: return shopSpot(335)
        case .frankGarden: return shopSpot(20)
        case .rosaHorses: return shopSpot(70)
        case .juanBreeding: return shopSpot(120)
        case .jumpArena: return SIMD2(720, -36)
        case .dressageArena: return SIMD2(752, -36)
        case .barrelArena: return SIMD2(-160, 520)
        case .raceTrack: return racetrack.center
        case .wildMeadow: return SIMD2(1150, 1250)
        case .beach: return SIMD2(-420, 1100)
        case .forest: return SIMD2(-180, -1280)
        }
    }

    private static func shopSpot(_ degrees: Float) -> SIMD2<Float> {
        let a = degrees * .pi / 180
        return townCenter + SIMD2(cos(a), sin(a)) * 38
    }

    /// Converts a legacy ranch-pixel point (wild horse homes) onto the map around the wild meadow.
    static func mapPoint(fromRanch point: CGPoint) -> SIMD2<Float> {
        let origin = WorldPlace.wildMeadow.point
        let d = SIMD2<Float>(Float(point.x - origin.x), Float(point.y - origin.y))
        return position(of: .wildMeadow) + d * 0.5
    }
}

/// Named world-map regions beyond the `WorldPlace` hubs (biomes, neighbor farms, landmarks).
enum WorldMapAnchor: String, CaseIterable {
    case ranch
    case town
    case farmHeather
    case farmArianna
    case farmLiz
    case farmWillow
    case showsEast
    case trackWest
    case beach
    case forest
    case darkForest
    case cave
    case mine
    case desert
    case tundra
    case busyCity
    case underwater
    case mountainsNorth
    case prairie
    case silverBay
    case coastWest

    var center: SIMD2<Float> {
        switch self {
        case .ranch: return SIMD2(0, 0)
        case .town: return WorldMapLayout3D.townCenter
        case .farmHeather: return SIMD2(-80, -720)
        case .farmArianna: return SIMD2(920, -640)
        case .farmLiz: return SIMD2(-120, 820)
        case .farmWillow: return SIMD2(980, 760)
        case .showsEast: return SIMD2(736, -36)
        case .trackWest: return SIMD2(-160, 580)
        case .beach: return SIMD2(-420, 1100)
        case .forest: return SIMD2(-180, -1280)
        case .darkForest: return SIMD2(1180, -980)
        case .cave: return SIMD2(40, -2200)
        case .mine: return SIMD2(2100, -1950)
        case .desert: return SIMD2(-2100, 2000)
        case .tundra: return SIMD2(2500, 2300)
        case .busyCity: return SIMD2(2800, -2550)
        case .underwater: return WorldMapLayout3D.basin.center
        case .mountainsNorth: return SIMD2(0, -3350)
        case .prairie: return SIMD2(1150, 1250)
        case .silverBay: return WorldMapLayout3D.bay.center
        case .coastWest: return SIMD2(-2950, -400)
        }
    }
}

/// Heightfield + biome coloring for the world map (mainland, not an island).
enum WorldMapTerrain {
    static func clamp(_ v: Float, _ a: Float, _ b: Float) -> Float { min(max(v, a), b) }

    static func smoothstep(_ e0: Float, _ e1: Float, _ x: Float) -> Float {
        let t = clamp((x - e0) / (e1 - e0), 0, 1)
        return t * t * (3 - 2 * t)
    }

    private static func fract(_ v: Float) -> Float { v - floor(v) }

    private static func hash2(_ i: Float, _ j: Float) -> Float {
        fract(sin(i * 127.1 + j * 311.7) * 43758.5453)
    }

    private static func vnoise(_ x: Float, _ z: Float) -> Float {
        let i = floor(x), j = floor(z)
        let fx = x - i, fz = z - j
        let ux = fx * fx * (3 - 2 * fx), uz = fz * fz * (3 - 2 * fz)
        let a = hash2(i, j), b = hash2(i + 1, j), c = hash2(i, j + 1), d = hash2(i + 1, j + 1)
        return a + (b - a) * ux + (c - a) * uz + (a - b - c + d) * ux * uz
    }

    static func fbm(_ x: Float, _ z: Float) -> Float {
        var s: Float = 0, amp: Float = 0.5, f: Float = 1
        for _ in 0..<4 {
            s += amp * vnoise(x * f, z * f)
            f *= 2.03
            amp *= 0.5
        }
        return s / 0.9375
    }

    private static func dist(_ x: Float, _ z: Float, _ cx: Float, _ cz: Float) -> Float {
        hypot(x - cx, z - cz)
    }

    static func coastX(_ z: Float) -> Float {
        let nwBulge: Float = 250 * exp(-pow((z + 3050) / 420, 2))
        let swell: Float = 150 * sin(z / 520)
        let ripple: Float = 90 * sin(z / 233 + 1.3)
        return -3080 + swell + ripple + nwBulge
    }

    /// Approximate signed distance to water in meters: > 0 land, < 0 sea / bay / pond.
    static func waterSigned(_ x: Float, _ z: Float) -> Float {
        var s = seaSigned(x, z)
        for p in WorldMapLayout3D.ponds {
            s = min(s, dist(x, z, p.x, p.z) - p.r)
        }
        return s
    }

    /// Signed distance to open salt water only (west coast, Silver Bay, NW basin) — beaches follow this.
    static func seaSigned(_ x: Float, _ z: Float) -> Float {
        var s = x - coastX(z)
        let bay = WorldMapLayout3D.bay
        let e = hypot((x - bay.center.x) / bay.rx, (z - bay.center.y) / bay.rz)
        s = min(s, (e - 1) * min(bay.rx, bay.rz))
        if x < bay.center.x {
            let halfWidth: Float = 120 + 40 * sin(x / 300)
            s = min(s, abs(z - bay.center.y) - halfWidth)
        }
        let basin = WorldMapLayout3D.basin
        s = min(s, dist(x, z, basin.center.x, basin.center.y) - basin.radius)
        if x < basin.center.x {
            s = min(s, abs(z - basin.center.y) - 30)
        }
        return s
    }

    static func desertMask(_ x: Float, _ z: Float) -> Float {
        let cx: Float = -2100, cz: Float = 2000
        let a = atan2(z - cz, x - cx)
        let lobes: Float = 0.16 * sin(3 * a + 1.0) + 0.10 * sin(5 * a + 2.2)
        let grain: Float = 0.10 * (fbm(x / 260, z / 260) - 0.5)
        let rr: Float = 560 * 1.45 * (1 + lobes + grain)
        return smoothstep(rr, rr - 160, dist(x, z, cx, cz))
    }

    static func tundraMask(_ x: Float, _ z: Float) -> Float {
        let cx: Float = 2500, cz: Float = 2300
        let a = atan2(z - cz, x - cx)
        let lobes: Float = 0.14 * sin(4 * a + 0.4)
        let grain: Float = 0.12 * (fbm(x / 300, z / 300) - 0.5)
        let rr: Float = 480 * 2.0 * (1 + lobes + grain)
        return smoothstep(rr, rr - 220, dist(x, z, cx, cz))
    }

    static func cityMask(_ x: Float, _ z: Float) -> Float {
        smoothstep(400, 330, dist(x, z, 2800, -2550))
    }

    static func forestMask(_ x: Float, _ z: Float) -> Float {
        let grain: Float = 1 + 0.15 * (fbm(x / 140, z / 140) - 0.5)
        return smoothstep(340, 280, dist(x, z, -180, -1280) * grain)
    }

    static func darkForestMask(_ x: Float, _ z: Float) -> Float {
        let grain: Float = 1 + 0.12 * (fbm(x / 120, z / 120) - 0.5)
        return smoothstep(300, 250, dist(x, z, 1180, -980) * grain)
    }

    /// Hubs, farms and venues sit on flattened pads.
    private static let flats: [(x: Float, z: Float, r: Float)] = [
        (0, 0, 70), (118, 12, 80), (736, -36, 50), (-160, 590, 80), (-80, -720, 60),
        (920, -640, 60), (-120, 820, 60), (980, 760, 60), (2100, -1950, 50), (-420, 1100, 40),
    ]

    private static func flatFactor(_ x: Float, _ z: Float) -> Float {
        var f: Float = 1
        for p in flats {
            f *= smoothstep(p.r, p.r + 140, dist(x, z, p.x, p.z))
        }
        return f
    }

    private static func duneWave(_ x: Float, _ z: Float) -> Float {
        let along: Float = (x * 0.55 + z * 0.83) / 34
        let bend: Float = 3 * sin(x / 160) + 2 * cos(z / 210)
        return 0.5 + 0.5 * sin(along + bend)
    }

    private static func landHeight(_ x: Float, _ z: Float) -> Float {
        let swell: Float = 1 + sin(x / 410) * cos(z / 360)
        var roll: Float = 9 * fbm(x / 650, z / 650) + 4 * swell
        roll *= flatFactor(x, z)
        let range: Float = 140 + 240 * fbm(x / 480, z / 480)
        let north: Float = smoothstep(-2650, -3450, z) * range
        let ridgeFall: Float = dist(x, z, 40, -2330) / 330
        let ridge: Float = 110 * exp(-ridgeFall * ridgeFall)
        let peakNoise: Float = 1 - abs(2 * fbm(x / 380, z / 380) - 1)
        let peaks: Float = tundraMask(x, z) * (40 + 300 * peakNoise * peakNoise)
        let dunes: Float = desertMask(x, z) * (5 + 10 * duneWave(x, z))
        let basin = WorldMapLayout3D.basin.center
        let cliff: Float = 60 * smoothstep(300, 110, dist(x, z, basin.x, basin.y))
        let h: Float = roll + north + ridge + peaks + dunes + cliff
        let cm = cityMask(x, z)
        return h * (1 - cm) + 4 * cm
    }

    /// Ground height in meters; sea level is y = 0.
    static func height(_ x: Float, _ z: Float) -> Float {
        let s = waterSigned(x, z)
        if s >= 0 {
            return 1.2 + landHeight(x, z) * smoothstep(0, 220, s)
        }
        return max(-38, s * 0.14) - 1
    }

    private static func mix(_ a: SIMD3<Float>, _ b: SIMD3<Float>, _ t: Float) -> SIMD3<Float> {
        a + (b - a) * t
    }

    static let grassDark = SIMD3<Float>(0.30, 0.50, 0.22)
    static let grassLit = SIMD3<Float>(0.60, 0.72, 0.30)
    static let sand = SIMD3<Float>(0.92, 0.84, 0.64)
    static let dune = SIMD3<Float>(0.88, 0.72, 0.46)
    static let duneLit = SIMD3<Float>(0.96, 0.84, 0.60)
    static let snow = SIMD3<Float>(0.95, 0.96, 0.98)
    static let rock = SIMD3<Float>(0.50, 0.50, 0.53)
    static let pave = SIMD3<Float>(0.56, 0.56, 0.57)
    static let seaShallow = SIMD3<Float>(0.20, 0.70, 0.72)
    static let seaDeep = SIMD3<Float>(0.05, 0.30, 0.48)
    static let forestFloor = SIMD3<Float>(0.38, 0.48, 0.20)
    static let darkFloor = SIMD3<Float>(0.10, 0.20, 0.12)

    static func color(_ x: Float, _ z: Float, height h: Float) -> SIMD3<Float> {
        let s = waterSigned(x, z)
        if s < 0 {
            return mix(seaShallow, seaDeep, smoothstep(0, -260, s))
        }
        var c = mix(grassDark, grassLit, fbm(x / 220, z / 220))
        c = mix(c, forestFloor, forestMask(x, z) * 0.8)
        c = mix(c, darkFloor, darkForestMask(x, z) * 0.9)
        let dm = desertMask(x, z)
        if dm > 0 {
            c = mix(c, mix(dune, duneLit, duneWave(x, z)), dm)
        }
        let tm = tundraMask(x, z)
        if tm > 0 {
            let rocky = smoothstep(0.55, 0.8, fbm(x / 90, z / 90))
            c = mix(c, mix(snow, rock, rocky * 0.7), tm)
        }
        if h > 160 { c = mix(c, rock, smoothstep(160, 240, h)) }
        if h > 280 { c = mix(c, snow, smoothstep(280, 360, h)) }
        let cm = cityMask(x, z)
        c = mix(c, pave, cm)
        let beach = smoothstep(70, 30, s) * (1 - cm) * (1 - tm)
        return mix(c, sand, beach)
    }

    static func isWater(_ x: Float, _ z: Float) -> Bool { waterSigned(x, z) < 0 }
}
