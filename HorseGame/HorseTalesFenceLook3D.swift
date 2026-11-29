import SceneKit
import UIKit

/// Soft HT fence / paddock / gate accents — chunky charming ranch wood, never Minecraft posts.
/// Sibling post-build only; does not rewrite RanchSCNWorld densify geometry.
enum HorseTalesFenceLook3D {

    static func applyAll(on root: SCNNode) {
        addPasturePaddockRing(on: root)
        addBarnYardGate(on: root)
        addWashRackRails(on: root)
        addLawnPickets(on: root)
        addMeadowSplitRails(on: root)
        addArenaOuterPosts(on: root)
        addGardenStakeFence(on: root)
        polishExistingFenceMaterials(on: root)
    }

    // MARK: - Pasture paddock

    /// Soft split-rail ring near pasture hub — Ride-and-Rescue scale, ranch neutrals.
    private static func addPasturePaddockRing(on root: SCNNode) {
        if root.childNode(withName: "htPasturePaddock", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPasturePaddock"
        let p = WorldCoords3D.place(.pasture)
        let bayCount = 8
        let radius: Float = 7.5
        for i in 0..<bayCount {
            let a0 = Float(i) / Float(bayCount) * .pi * 2
            let a1 = Float(i + 1) / Float(bayCount) * .pi * 2
            let x0 = p.x + cos(a0) * radius
            let z0 = p.z + sin(a0) * radius
            let x1 = p.x + cos(a1) * radius
            let z1 = p.z + sin(a1) * radius
            let midX = (x0 + x1) * 0.5
            let midZ = (z0 + z1) * 0.5
            let dx = x1 - x0
            let dz = z1 - z0
            let len = hypot(dx, dz)
            let yaw = atan2(dx, dz)
            let bay = GeometryKit3D.splitRailBay(width: CGFloat(len), material: Materials3D.wood())
            bay.position = SCNVector3(midX, 0, midZ)
            bay.eulerAngles.y = yaw
            group.addChildNode(bay)
        }
        root.addChildNode(group)
    }

    // MARK: - Barn yard gate

    /// Soft hinged gate silhouette at barn approach — HT charm, not industrial steel.
    private static func addBarnYardGate(on root: SCNNode) {
        if root.childNode(withName: "htBarnYardGate", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBarnYardGate"
        let barn = WorldCoords3D.place(.barn)
        let house = WorldCoords3D.place(.house)
        let t: Float = 0.55
        let gx = house.x + (barn.x - house.x) * t
        let gz = house.z + (barn.z - house.z) * t
        let gate = GeometryKit3D.ranchGate(width: 2.8)
        gate.position = SCNVector3(gx, 0, gz)
        gate.eulerAngles.y = atan2(barn.x - house.x, barn.z - house.z)
        group.addChildNode(gate)
        // Soft latch post markers
        for sign: Float in [-1.5, 1.5] {
            let post = GeometryKit3D.fencePost(height: 1.35)
            post.position = SCNVector3(gx + sign * 0.15, 0, gz + sign * 0.9)
            group.addChildNode(post)
        }
        root.addChildNode(group)
    }

    // MARK: - Wash rack

    /// Soft side rails framing wash rack — contained, dry wood.
    private static func addWashRackRails(on root: SCNNode) {
        if root.childNode(withName: "htWashRails", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htWashRails"
        let p = WorldCoords3D.place(.washRack)
        for i in 0..<2 {
            let rail = GeometryKit3D.hitchRail(width: 2.6, material: Materials3D.wood())
            rail.position = SCNVector3(p.x + (i == 0 ? -1.8 : 1.8), 0, p.z)
            rail.eulerAngles.y = .pi / 2
            group.addChildNode(rail)
        }
        let mat = Materials3D.wood()
        for corner in [(-1.6, -1.2), (1.6, -1.2), (-1.6, 1.2), (1.6, 1.2)] as [(Float, Float)] {
            let post = GeometryKit3D.fencePost(height: 1.1, material: mat)
            post.position = SCNVector3(p.x + corner.0, 0, p.z + corner.1)
            group.addChildNode(post)
        }
        root.addChildNode(group)
    }

    // MARK: - Lawn pickets

    /// Soft short picket run near house lawn — charming, never plastic white.
    private static func addLawnPickets(on root: SCNNode) {
        if root.childNode(withName: "htLawnPickets", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htLawnPickets"
        let p = WorldCoords3D.place(.lawn)
        let run = GeometryKit3D.picketRun(count: 9, spacing: 0.42)
        run.position = SCNVector3(p.x - 3.5, 0, p.z + 2.0)
        group.addChildNode(run)
        let run2 = GeometryKit3D.picketRun(count: 7, spacing: 0.42)
        run2.position = SCNVector3(p.x + 2.5, 0, p.z - 1.5)
        run2.eulerAngles.y = .pi / 2
        group.addChildNode(run2)
        root.addChildNode(group)
    }

    // MARK: - Meadow split rails

    /// Soft broken split-rail segments at wild meadow edge — painterly depth cue.
    private static func addMeadowSplitRails(on root: SCNNode) {
        if root.childNode(withName: "htMeadowRails", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMeadowRails"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let bay = GeometryKit3D.splitRailBay(width: 2.4 + CGFloat(i % 2) * 0.4)
            bay.position = SCNVector3(
                p.x + Float(i) * 2.8 - 5.0,
                0,
                p.z + (i % 2 == 0 ? 3.2 : 4.0)
            )
            bay.eulerAngles.y = Float(i) * 0.15 - 0.3
            group.addChildNode(bay)
        }
        root.addChildNode(group)
    }

    // MARK: - Arena outer posts

    /// Soft paddock posts outside barrel arena — dry wood, soft chamfer.
    private static func addArenaOuterPosts(on root: SCNNode) {
        if root.childNode(withName: "htArenaOuterPosts", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htArenaOuterPosts"
        let p = WorldCoords3D.place(.barrelArena)
        let mat = Materials3D.wood()
        for i in 0..<12 {
            let a = Float(i) / 12 * .pi * 2
            let post = GeometryKit3D.fencePost(height: 1.25, material: mat)
            post.position = SCNVector3(p.x + cos(a) * 9.5, 0, p.z + sin(a) * 9.5)
            group.addChildNode(post)
            if i % 2 == 0 {
                let rail = GeometryKit3D.softRailBar(length: 4.6, material: mat)
                rail.position = SCNVector3(
                    p.x + cos(a + 0.26) * 9.5,
                    0.85,
                    p.z + sin(a + 0.26) * 9.5
                )
                rail.eulerAngles.y = a + .pi / 2
                group.addChildNode(rail)
            }
        }
        root.addChildNode(group)
    }

    // MARK: - Garden stakes

    /// Soft garden plot stake fence — Frank’s plots, ranch neutrals.
    private static func addGardenStakeFence(on root: SCNNode) {
        if root.childNode(withName: "htGardenStakes", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htGardenStakes"
        let p = WorldCoords3D.place(.frankGarden)
        let mat = Materials3D.wood(UIColor(red: 0.55, green: 0.42, blue: 0.28, alpha: 1))
        for i in 0..<10 {
            let stake = GeometryKit3D.fencePost(height: 0.7, radius: 0.035, material: mat)
            stake.position = SCNVector3(p.x + Float(i) * 0.55 - 2.5, 0, p.z + 1.8)
            group.addChildNode(stake)
        }
        let twine = GeometryKit3D.softRailBar(length: 5.2, radius: 0.02, material: Materials3D.rope())
        twine.position = SCNVector3(p.x, 0.55, p.z + 1.8)
        group.addChildNode(twine)
        root.addChildNode(group)
    }

    // MARK: - Material polish

    /// Soften any existing fence/rail/post materials — dry ranch wood, no plastic gloss.
    private static func polishExistingFenceMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let geo = node.geometry else { return }
            let name = (node.name ?? "").lowercased()
            guard name.contains("fence") || name.contains("rail") || name.contains("post")
                || name.contains("picket") || name.contains("gate") || name.contains("paddock") else { return }
            for mat in geo.materials {
                mat.lightingModel = .physicallyBased
                mat.roughness.contents = NSNumber(value: 0.82)
                mat.metalness.contents = NSNumber(value: 0.02)
                if mat.diffuse.contents == nil {
                    mat.diffuse.contents = TextureFactory3D.fenceBoard
                }
                if mat.multiply.contents == nil {
                    mat.multiply.contents = UIColor(red: 0.96, green: 0.94, blue: 0.90, alpha: 1)
                }
            }
        }
    }
}
