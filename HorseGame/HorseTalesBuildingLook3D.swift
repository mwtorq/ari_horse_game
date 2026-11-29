import SceneKit
import UIKit

/// Soft HT building accents — porch, window boxes, chimney smoke, barn loft cues.
/// Sibling post-build only; never rewrites RanchSCNWorld densify building meshes.
enum HorseTalesBuildingLook3D {

    static func applyAll(on root: SCNNode) {
        addHousePorchPosts(on: root)
        addHouseWindowBoxes(on: root)
        addChimneySmokePuffs(on: root)
        addBarnLoftFrame(on: root)
        addBarnCornerTrim(on: root)
        addTownAwningCards(on: root)
        addRoofRidgeCaps(on: root)
        addWeatherVane(on: root)
        polishBuildingMaterials(on: root)
    }

    // MARK: - House porch

    /// Soft porch posts + beam near house — ranch wood, R&R scale.
    private static func addHousePorchPosts(on root: SCNNode) {
        if root.childNode(withName: "htHousePorch", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHousePorch"
        let p = WorldCoords3D.place(.house)
        let mat = Materials3D.wood()
        for x in [-1.6, 1.6] as [Float] {
            let post = GeometryKit3D.fencePost(height: 2.4, radius: 0.07, material: mat)
            post.position = SCNVector3(p.x + x, 0, p.z + 2.4)
            group.addChildNode(post)
        }
        let beam = GeometryKit3D.softRailBar(length: 3.4, radius: 0.06, material: mat)
        beam.position = SCNVector3(p.x, 2.25, p.z + 2.4)
        group.addChildNode(beam)
        // Soft porch floor plank card
        let deck = SCNNode(geometry: SCNBox(width: 3.6, height: 0.08, length: 1.4, chamferRadius: 0.02))
        deck.geometry?.firstMaterial = Materials3D.wood(UIColor(red: 0.55, green: 0.42, blue: 0.28, alpha: 1))
        deck.position = SCNVector3(p.x, 0.04, p.z + 2.1)
        deck.name = "htPorchDeck"
        deck.castsShadow = true
        group.addChildNode(deck)
        root.addChildNode(group)
    }

    // MARK: - Window boxes

    /// Soft flower boxes under house windows — HT charm, ranch neutrals + meadow blooms.
    private static func addHouseWindowBoxes(on root: SCNNode) {
        if root.childNode(withName: "htWindowBoxes", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWindowBoxes"
        let p = WorldCoords3D.place(.house)
        for (i, xOff) in [-1.4, 0.0, 1.4].enumerated() {
            let box = GeometryKit3D.windowBox()
            box.position = SCNVector3(p.x + Float(xOff), 1.35, p.z + 2.55)
            group.addChildNode(box)
            let tuft = GeometryKit3D.flowerTuft(scale: 0.85)
            tuft.position = SCNVector3(p.x + Float(xOff), 1.55, p.z + 2.55)
            group.addChildNode(tuft)
            if i == 1 {
                let tuft2 = GeometryKit3D.flowerTuft(scale: 0.65)
                tuft2.position = SCNVector3(p.x + 0.18, 1.52, p.z + 2.6)
                group.addChildNode(tuft2)
            }
        }
        root.addChildNode(group)
    }

    // MARK: - Chimney smoke

    /// Soft chimney smoke puffs — painterly constant cards, never black soot columns.
    private static func addChimneySmokePuffs(on root: SCNNode) {
        if root.childNode(withName: "htChimneySmoke", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htChimneySmoke"
        let p = WorldCoords3D.place(.house)
        let mat = SCNMaterial()
        mat.lightingModel = .constant
        mat.diffuse.contents = TextureFactory3D.smokePuff
        mat.transparency = 0.45
        mat.isDoubleSided = true
        mat.writesToDepthBuffer = false
        mat.blendMode = .alpha
        for i in 0..<5 {
            let puff = SCNNode(geometry: SCNPlane(width: CGFloat(0.9 + Double(i) * 0.15), height: CGFloat(0.7 + Double(i) * 0.12)))
            puff.geometry?.firstMaterial = mat
            puff.position = SCNVector3(
                p.x - 1.2 + Float(i) * 0.15,
                4.2 + Float(i) * 0.55,
                p.z - 0.5
            )
            puff.eulerAngles.y = Float(i) * 0.3
            puff.castsShadow = false
            group.addChildNode(puff)
        }
        root.addChildNode(group)
    }

    // MARK: - Barn loft

    /// Soft loft door frame accent on barn face — dry wood trim.
    private static func addBarnLoftFrame(on root: SCNNode) {
        if root.childNode(withName: "htBarnLoft", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBarnLoft"
        let p = WorldCoords3D.place(.barn)
        let mat = Materials3D.wood(UIColor(red: 0.42, green: 0.28, blue: 0.18, alpha: 1))
        let frame = GeometryKit3D.doorFrame(width: 1.6, height: 1.8, material: mat)
        frame.position = SCNVector3(p.x, 2.8, p.z + 3.2)
        group.addChildNode(frame)
        // Soft loft plank door card
        let door = SCNNode(geometry: SCNBox(width: 1.35, height: 1.5, length: 0.08, chamferRadius: 0.02))
        door.geometry?.firstMaterial = Materials3D.wood()
        door.geometry?.firstMaterial?.diffuse.contents = TextureFactory3D.barnLoftDoor
        door.position = SCNVector3(p.x, 2.75, p.z + 3.15)
        door.name = "htLoftDoor"
        door.castsShadow = true
        group.addChildNode(door)
        root.addChildNode(group)
    }

    // MARK: - Barn corner trim

    /// Soft corner trim posts at barn — chunky charming, not kit cubes.
    private static func addBarnCornerTrim(on root: SCNNode) {
        if root.childNode(withName: "htBarnCorners", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBarnCorners"
        let p = WorldCoords3D.place(.barn)
        let mat = Materials3D.wood(UIColor(red: 0.38, green: 0.24, blue: 0.16, alpha: 1))
        let offs: [(Float, Float)] = [(-4.2, -3.5), (4.2, -3.5), (-4.2, 3.5), (4.2, 3.5)]
        for (ox, oz) in offs {
            let trim = GeometryKit3D.fencePost(height: 3.6, radius: 0.09, material: mat)
            trim.position = SCNVector3(p.x + ox, 0, p.z + oz)
            group.addChildNode(trim)
        }
        root.addChildNode(group)
    }

    // MARK: - Town awnings

    /// Soft fabric awning cards at town plaza shops — ranch neutrals, not pink.
    private static func addTownAwningCards(on root: SCNNode) {
        if root.childNode(withName: "htTownAwnings", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTownAwnings"
        let places: [WorldPlace] = [.garyTack, .maryTreats, .rayBoutique]
        let colors: [UIColor] = [
            UIColor(red: 0.22, green: 0.38, blue: 0.52, alpha: 1),
            UIColor(red: 0.55, green: 0.32, blue: 0.22, alpha: 1),
            UIColor(red: 0.28, green: 0.45, blue: 0.35, alpha: 1),
        ]
        for (idx, place) in places.enumerated() {
            let p = WorldCoords3D.place(place)
            let awning = GeometryKit3D.awningCard(width: 2.8, depth: 1.1, color: colors[idx])
            awning.position = SCNVector3(p.x, 2.4, p.z + 1.8)
            group.addChildNode(awning)
        }
        root.addChildNode(group)
    }

    // MARK: - Roof ridge caps

    /// Soft ridge-cap accents on house + barn rooflines — shingle read.
    private static func addRoofRidgeCaps(on root: SCNNode) {
        if root.childNode(withName: "htRidgeCaps", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRidgeCaps"
        let mat = Materials3D.shingles()
        for place in [WorldPlace.house, .barn] {
            let p = WorldCoords3D.place(place)
            let y: Float = place == .house ? 4.6 : 5.2
            let len: CGFloat = place == .house ? 5.5 : 8.0
            let ridge = SCNNode(geometry: SCNCapsule(capRadius: 0.08, height: len))
            ridge.geometry?.firstMaterial = mat
            ridge.eulerAngles.z = .pi / 2
            ridge.position = SCNVector3(p.x, y, p.z)
            ridge.name = "htRidge-\(place.rawValue)"
            ridge.castsShadow = true
            group.addChildNode(ridge)
        }
        root.addChildNode(group)
    }

    // MARK: - Weather vane

    /// Soft weather vane on barn roof — simple silhouette, ranch charm.
    private static func addWeatherVane(on root: SCNNode) {
        if root.childNode(withName: "htWeatherVane", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWeatherVane"
        let p = WorldCoords3D.place(.barn)
        let vane = GeometryKit3D.weatherVane()
        vane.position = SCNVector3(p.x, 5.6, p.z)
        group.addChildNode(vane)
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft building material polish — dry wood, soft terracotta barn, no plastic gloss.
    private static func polishBuildingMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let geo = node.geometry else { return }
            let name = (node.name ?? "").lowercased()
            guard name.contains("barn") || name.contains("house") || name.contains("porch")
                || name.contains("roof") || name.contains("siding") || name.contains("loft")
                || name.contains("awning") || name.contains("chimney") else { return }
            for mat in geo.materials {
                mat.lightingModel = .physicallyBased
                if name.contains("roof") || name.contains("shingle") || name.contains("ridge") {
                    mat.roughness.contents = NSNumber(value: 0.88)
                    mat.metalness.contents = NSNumber(value: 0.02)
                } else if name.contains("siding") || name.contains("barn") {
                    mat.roughness.contents = NSNumber(value: 0.76)
                    if mat.multiply.contents == nil {
                        mat.multiply.contents = UIColor(red: 0.98, green: 0.94, blue: 0.90, alpha: 1)
                    }
                } else {
                    mat.roughness.contents = NSNumber(value: 0.8)
                    mat.metalness.contents = NSNumber(value: 0.02)
                }
            }
        }
    }
}
