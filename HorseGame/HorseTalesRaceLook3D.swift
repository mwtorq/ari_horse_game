import SceneKit
import UIKit

/// Soft HT race-track accents — start gates, rail banners, finish posts, grandstand plank.
/// Sibling post-build only; complements ArenaLook without densify ownership.
enum HorseTalesRaceLook3D {

    static func addAll(on root: SCNNode) {
        applyAll(on: root)
    }

    static func applyAll(on root: SCNNode) {
        addStartGate(on: root)
        addRailBanners(on: root)
        addFinishPosts(on: root)
        addGrandstandPlanks(on: root)
        addRaceDustMotes(on: root)
        addRailFlowerBoxes(on: root)
        addPaddockNumbers(on: root)
        addWinnerCircle(on: root)
        polishRaceMaterials(on: root)
    }

    // MARK: - Winner circle

    /// Soft winner-circle sand ring near finish — dry dirt, never green.
    private static func addWinnerCircle(on root: SCNNode) {
        if root.childNode(withName: "htWinnerCircle", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWinnerCircle"
        let p = WorldCoords3D.place(.raceTrack)
        let mat = SCNMaterial()
        mat.lightingModel = .lambert
        mat.diffuse.contents = TextureFactory3D.sandDune
        mat.roughness.contents = NSNumber(value: 0.94)
        mat.multiply.contents = UIColor(red: 0.85, green: 0.75, blue: 0.55, alpha: 1)
        let ring = SCNNode(geometry: SCNCylinder(radius: 2.2, height: 0.04))
        ring.geometry?.firstMaterial = mat
        ring.position = SCNVector3(p.x + 10.5, 0.02, p.z)
        ring.name = "htWinnerSand"
        ring.castsShadow = false
        group.addChildNode(ring)
        for i in 0..<6 {
            let a = Float(i) / 6 * .pi * 2
            let post = GeometryKit3D.fencePost(height: 0.9, radius: 0.04)
            post.position = SCNVector3(p.x + 10.5 + cos(a) * 2.3, 0, p.z + sin(a) * 2.3)
            group.addChildNode(post)
        }
        root.addChildNode(group)
    }

    // MARK: - Start gate

    /// Soft start gate frame at race track — ranch wood, not industrial steel.
    private static func addStartGate(on root: SCNNode) {
        if root.childNode(withName: "htRaceStartGate", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRaceStartGate"
        let p = WorldCoords3D.place(.raceTrack)
        let gate = GeometryKit3D.ranchGate(width: 3.5)
        gate.position = SCNVector3(p.x - 8.0, 0, p.z)
        group.addChildNode(gate)
        for i in 0..<3 {
            let bar = GeometryKit3D.softRailBar(length: 3.2, radius: 0.03)
            bar.position = SCNVector3(p.x - 8.0, 0.4 + Float(i) * 0.35, p.z)
            group.addChildNode(bar)
        }
        root.addChildNode(group)
    }

    // MARK: - Rail banners

    /// Soft fabric banners along race rail — ranch-neutral stripes.
    private static func addRailBanners(on root: SCNNode) {
        if root.childNode(withName: "htRaceBanners", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRaceBanners"
        let p = WorldCoords3D.place(.raceTrack)
        let colors: [UIColor] = [
            UIColor(red: 0.22, green: 0.38, blue: 0.52, alpha: 1),
            UIColor(red: 0.55, green: 0.32, blue: 0.22, alpha: 1),
            UIColor(red: 0.28, green: 0.45, blue: 0.32, alpha: 1),
            UIColor(red: 0.45, green: 0.35, blue: 0.22, alpha: 1),
        ]
        for i in 0..<8 {
            let a = Float(i) / 8 * .pi * 2
            let banner = GeometryKit3D.raceBanner(color: colors[i % colors.count])
            banner.position = SCNVector3(p.x + cos(a) * 12.0, 1.4, p.z + sin(a) * 7.0)
            banner.eulerAngles.y = a + .pi / 2
            group.addChildNode(banner)
        }
        root.addChildNode(group)
    }

    // MARK: - Finish posts

    /// Soft finish line posts + bunting card.
    private static func addFinishPosts(on root: SCNNode) {
        if root.childNode(withName: "htRaceFinish", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRaceFinish"
        let p = WorldCoords3D.place(.raceTrack)
        let mat = Materials3D.wood()
        for xSign: Float in [-1, 1] {
            let post = GeometryKit3D.fencePost(height: 2.8, radius: 0.08, material: mat)
            post.position = SCNVector3(p.x + 8.0, 0, p.z + xSign * 2.5)
            group.addChildNode(post)
        }
        let bunting = SCNNode(geometry: SCNPlane(width: 5.2, height: 0.6))
        let bMat = SCNMaterial()
        bMat.lightingModel = .constant
        bMat.diffuse.contents = TextureFactory3D.raceBunting
        bMat.isDoubleSided = true
        bMat.writesToDepthBuffer = false
        bunting.geometry?.firstMaterial = bMat
        bunting.position = SCNVector3(p.x + 8.0, 2.5, p.z)
        bunting.castsShadow = false
        group.addChildNode(bunting)
        root.addChildNode(group)
    }

    // MARK: - Grandstand

    /// Soft simple grandstand plank risers — chunky charming, not stadium mesh.
    private static func addGrandstandPlanks(on root: SCNNode) {
        if root.childNode(withName: "htGrandstand", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGrandstand"
        let p = WorldCoords3D.place(.raceTrack)
        let mat = Materials3D.wood()
        for i in 0..<4 {
            let plank = SCNNode(geometry: SCNBox(width: 6.0, height: 0.12, length: 0.7, chamferRadius: 0.02))
            plank.geometry?.firstMaterial = mat
            plank.position = SCNVector3(p.x, 0.3 + Float(i) * 0.4, p.z - 10.0 - Float(i) * 0.5)
            plank.castsShadow = true
            plank.name = "htGrandPlank-\(i)"
            group.addChildNode(plank)
        }
        root.addChildNode(group)
    }

    // MARK: - Dust

    /// Soft dry dust motes along track — never wet green haze.
    private static func addRaceDustMotes(on root: SCNNode) {
        if root.childNode(withName: "htRaceDust", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRaceDust"
        let p = WorldCoords3D.place(.raceTrack)
        let mat = SCNMaterial()
        mat.lightingModel = .constant
        mat.diffuse.contents = TextureFactory3D.dustMote
        mat.transparency = 0.4
        mat.isDoubleSided = true
        mat.writesToDepthBuffer = false
        for i in 0..<10 {
            let a = Float(i) / 10 * .pi * 2
            let card = SCNNode(geometry: SCNPlane(width: 0.7, height: 0.45))
            card.geometry?.firstMaterial = mat
            card.position = SCNVector3(p.x + cos(a) * 9.0, 0.5, p.z + sin(a) * 5.5)
            card.castsShadow = false
            group.addChildNode(card)
        }
        root.addChildNode(group)
    }

    // MARK: - Flower boxes

    /// Soft flower boxes along inner rail.
    private static func addRailFlowerBoxes(on root: SCNNode) {
        if root.childNode(withName: "htRaceFlowers", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRaceFlowers"
        let p = WorldCoords3D.place(.raceTrack)
        for i in 0..<8 {
            let a = Float(i) / 8 * .pi * 2
            let box = GeometryKit3D.windowBox(width: 0.8)
            box.position = SCNVector3(p.x + cos(a) * 6.5, 0.1, p.z + sin(a) * 4.0)
            group.addChildNode(box)
            let flower = GeometryKit3D.flowerTuft(scale: 0.8)
            flower.position = SCNVector3(p.x + cos(a) * 6.5, 0.28, p.z + sin(a) * 4.0)
            group.addChildNode(flower)
        }
        root.addChildNode(group)
    }

    // MARK: - Paddock numbers

    /// Soft paddock number posts near race paddock edge.
    private static func addPaddockNumbers(on root: SCNNode) {
        if root.childNode(withName: "htPaddockNums", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPaddockNums"
        let p = WorldCoords3D.place(.raceTrack)
        for i in 0..<5 {
            let plate = GeometryKit3D.stallNamePlate(index: i)
            plate.position = SCNVector3(p.x - 10.0, 1.2, p.z - 4.0 + Float(i) * 1.5)
            group.addChildNode(plate)
            let post = GeometryKit3D.fencePost(height: 1.3)
            post.position = SCNVector3(p.x - 10.0, 0, p.z - 4.0 + Float(i) * 1.5)
            group.addChildNode(post)
        }
        root.addChildNode(group)
    }

    // MARK: - Polish

    private static func polishRaceMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let geo = node.geometry else { return }
            let name = (node.name ?? "").lowercased()
            guard name.contains("race") || name.contains("grand") || name.contains("banner")
                || name.contains("finish") || name.contains("paddock") || name.contains("bunting") else { return }
            for mat in geo.materials {
                if name.contains("dust") || name.contains("bunting") || name.contains("banner") {
                    mat.writesToDepthBuffer = false
                } else {
                    mat.roughness.contents = NSNumber(value: 0.8)
                    mat.metalness.contents = NSNumber(value: 0.02)
                }
            }
        }
    }
}
