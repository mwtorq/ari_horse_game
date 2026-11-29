import SceneKit
import UIKit

/// Soft HT farrier-shop accents near the barn — anvil, hoof stand, shoe wall, forge glow.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesFarrierLook3D {

    static func applyAll(on root: SCNNode) {
        addAnvilStation(on: root)
        addHoofStand(on: root)
        addShoeWall(on: root)
        addRaspRack(on: root)
        addForgeGlow(on: root)
        addApronHook(on: root)
        addScrapBin(on: root)
        addNailCaddy(on: root)
        polishFarrierMaterials(on: root)
    }

    // MARK: - Anvil

    /// Soft anvil on wood stump beside the barn wash aisle.
    private static func addAnvilStation(on root: SCNNode) {
        if root.childNode(withName: "htFarrierAnvil", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFarrierAnvil"
        let p = WorldCoords3D.place(.barn)
        let anvil = GeometryKit3D.farrierAnvil()
        anvil.position = SCNVector3(p.x - 4.5, 0, p.z + 3.2)
        group.addChildNode(anvil)
        root.addChildNode(group)
    }

    // MARK: - Hoof stand

    /// Soft three-legged hoof / shoeing stand.
    private static func addHoofStand(on root: SCNNode) {
        if root.childNode(withName: "htHoofStand", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHoofStand"
        let p = WorldCoords3D.place(.barn)
        let stand = GeometryKit3D.hoofStand()
        stand.position = SCNVector3(p.x - 3.2, 0, p.z + 4.0)
        group.addChildNode(stand)
        root.addChildNode(group)
    }

    // MARK: - Shoe wall

    /// Soft wall rack of finished horseshoes.
    private static func addShoeWall(on root: SCNNode) {
        if root.childNode(withName: "htShoeWall", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htShoeWall"
        let p = WorldCoords3D.place(.barn)
        let wall = GeometryKit3D.shoeWall()
        wall.position = SCNVector3(p.x - 5.2, 1.5, p.z + 2.0)
        group.addChildNode(wall)
        root.addChildNode(group)
    }

    // MARK: - Rasp rack

    /// Soft rasp / tool rack on a post.
    private static func addRaspRack(on root: SCNNode) {
        if root.childNode(withName: "htRaspRack", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRaspRack"
        let p = WorldCoords3D.place(.barn)
        let rack = GeometryKit3D.raspRack()
        rack.position = SCNVector3(p.x - 2.4, 0, p.z + 2.6)
        group.addChildNode(rack)
        root.addChildNode(group)
    }

    // MARK: - Forge glow

    /// Soft forge / coal-pot warm glow — omni only, no harsh black smoke.
    private static func addForgeGlow(on root: SCNNode) {
        if root.childNode(withName: "htForgeGlow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htForgeGlow"
        let p = WorldCoords3D.place(.barn)
        let forge = GeometryKit3D.forgePot()
        forge.position = SCNVector3(p.x - 5.8, 0, p.z + 3.8)
        group.addChildNode(forge)
        root.addChildNode(group)
    }

    // MARK: - Apron hook

    /// Soft leather apron hanging on a peg.
    private static func addApronHook(on root: SCNNode) {
        if root.childNode(withName: "htFarrierApron", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFarrierApron"
        let p = WorldCoords3D.place(.barn)
        let apron = GeometryKit3D.leatherApron()
        apron.position = SCNVector3(p.x - 4.0, 1.6, p.z + 1.6)
        group.addChildNode(apron)
        root.addChildNode(group)
    }

    // MARK: - Scrap bin

    /// Soft scrap-metal / clinch bin.
    private static func addScrapBin(on root: SCNNode) {
        if root.childNode(withName: "htScrapBin", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htScrapBin"
        let p = WorldCoords3D.place(.barn)
        let bin = GeometryKit3D.scrapBin()
        bin.position = SCNVector3(p.x - 6.2, 0, p.z + 2.4)
        group.addChildNode(bin)
        root.addChildNode(group)
    }

    // MARK: - Nail caddy

    /// Soft nail / clinch caddy on the anvil stump ledge.
    private static func addNailCaddy(on root: SCNNode) {
        if root.childNode(withName: "htNailCaddy", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htNailCaddy"
        let p = WorldCoords3D.place(.barn)
        let caddy = GeometryKit3D.nailCaddy()
        caddy.position = SCNVector3(p.x - 4.0, 0.55, p.z + 3.0)
        group.addChildNode(caddy)
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft satin metal + dry leather — no chrome glare, no black outlines.
    private static func polishFarrierMaterials(on root: SCNNode) {
        let names = [
            "htFarrierAnvil", "htHoofStand", "htShoeWall", "htRaspRack",
            "htForgeGlow", "htFarrierApron", "htScrapBin", "htNailCaddy",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("metal") || n.contains("anvil") || n.contains("shoe") || n.contains("rasp") {
                        mat.lightingModel = .physicallyBased
                        mat.roughness.contents = NSNumber(value: 0.55)
                        mat.metalness.contents = NSNumber(value: 0.55)
                    } else if n.contains("leather") || n.contains("apron") {
                        mat.roughness.contents = NSNumber(value: 0.82)
                        mat.metalness.contents = NSNumber(value: 0.0)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.88)
                        mat.metalness.contents = NSNumber(value: 0.02)
                    }
                }
            }
        }
    }
}
