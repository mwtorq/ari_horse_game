import SceneKit
import UIKit

/// Soft HT grain-silo accents at barn — tower, ladder, chute, auger, catwalk, warning stripe.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSiloLook3D {

    static func applyAll(on root: SCNNode) {
        addSiloTower(on: root)
        addSiloLadder(on: root)
        addUnloadChute(on: root)
        addAugerPipe(on: root)
        addSiloCatwalk(on: root)
        addWarningStripe(on: root)
        addFillCap(on: root)
        addFoundationRing(on: root)
        polishSiloMaterials(on: root)
    }

    // MARK: - Tower

    /// Soft grain silo tower.
    private static func addSiloTower(on root: SCNNode) {
        if root.childNode(withName: "htSiloTower", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSiloTower"
        let p = WorldCoords3D.place(.barn)
        let tower = GeometryKit3D.grainSiloTower()
        tower.position = SCNVector3(p.x + 8.5, 0, p.z - 4.0)
        group.addChildNode(tower)
        root.addChildNode(group)
    }

    // MARK: - Ladder

    /// Soft exterior silo ladder.
    private static func addSiloLadder(on root: SCNNode) {
        if root.childNode(withName: "htSiloLadder", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSiloLadder"
        let p = WorldCoords3D.place(.barn)
        let ladder = GeometryKit3D.loftLadder()
        ladder.scale = SCNVector3(1, 1.4, 1)
        ladder.position = SCNVector3(p.x + 9.6, 0, p.z - 4.0)
        group.addChildNode(ladder)
        root.addChildNode(group)
    }

    // MARK: - Unload chute

    /// Soft unload chute.
    private static func addUnloadChute(on root: SCNNode) {
        if root.childNode(withName: "htSiloChute", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSiloChute"
        let p = WorldCoords3D.place(.barn)
        let chute = GeometryKit3D.grainChute()
        chute.position = SCNVector3(p.x + 7.2, 1.0, p.z - 4.0)
        group.addChildNode(chute)
        root.addChildNode(group)
    }

    // MARK: - Auger

    /// Soft auger pipe to barn.
    private static func addAugerPipe(on root: SCNNode) {
        if root.childNode(withName: "htSiloAuger", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSiloAuger"
        let p = WorldCoords3D.place(.barn)
        let auger = GeometryKit3D.augerPipe()
        auger.position = SCNVector3(p.x + 6.0, 3.5, p.z - 3.0)
        group.addChildNode(auger)
        root.addChildNode(group)
    }

    // MARK: - Catwalk

    /// Soft silo top catwalk ring.
    private static func addSiloCatwalk(on root: SCNNode) {
        if root.childNode(withName: "htSiloCatwalk", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSiloCatwalk"
        let p = WorldCoords3D.place(.barn)
        let walk = GeometryKit3D.siloCatwalkRing()
        walk.position = SCNVector3(p.x + 8.5, 5.5, p.z - 4.0)
        group.addChildNode(walk)
        root.addChildNode(group)
    }

    // MARK: - Warning stripe

    /// Soft safety stripe band on silo.
    private static func addWarningStripe(on root: SCNNode) {
        if root.childNode(withName: "htSiloStripe", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSiloStripe"
        let p = WorldCoords3D.place(.barn)
        let stripe = SCNNode(geometry: SCNTorus(ringRadius: 1.22, pipeRadius: 0.06))
        let m = SCNMaterial()
        m.lightingModel = .lambert
        m.diffuse.contents = TextureFactory3D.siloWarning
        m.roughness.contents = NSNumber(value: 0.85)
        stripe.geometry?.firstMaterial = m
        stripe.position = SCNVector3(p.x + 8.5, 2.5, p.z - 4.0)
        stripe.castsShadow = false
        stripe.name = "htSiloWarnBand"
        group.addChildNode(stripe)
        root.addChildNode(group)
    }

    // MARK: - Fill cap

    /// Soft fill-cap dome.
    private static func addFillCap(on root: SCNNode) {
        if root.childNode(withName: "htSiloCap", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSiloCap"
        let p = WorldCoords3D.place(.barn)
        let cap = GeometryKit3D.siloFillCap()
        cap.position = SCNVector3(p.x + 8.5, 6.2, p.z - 4.0)
        group.addChildNode(cap)
        root.addChildNode(group)
    }

    // MARK: - Foundation

    /// Soft concrete foundation ring.
    private static func addFoundationRing(on root: SCNNode) {
        if root.childNode(withName: "htSiloFound", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSiloFound"
        let p = WorldCoords3D.place(.barn)
        let ring = GeometryKit3D.siloFoundation()
        ring.position = SCNVector3(p.x + 8.5, 0, p.z - 4.0)
        group.addChildNode(ring)
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft painted metal silo — cool ranch, no chrome glare.
    private static func polishSiloMaterials(on root: SCNNode) {
        let names = [
            "htSiloTower", "htSiloLadder", "htSiloChute", "htSiloAuger",
            "htSiloCatwalk", "htSiloStripe", "htSiloCap", "htSiloFound",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("metal") || n.contains("auger") || n.contains("chute") || n.contains("tower") {
                        mat.roughness.contents = NSNumber(value: 0.55)
                        mat.metalness.contents = NSNumber(value: 0.4)
                    } else if n.contains("found") || n.contains("concrete") {
                        mat.roughness.contents = NSNumber(value: 0.95)
                        mat.metalness.contents = NSNumber(value: 0.0)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.88)
                        mat.metalness.contents = NSNumber(value: 0.05)
                    }
                }
            }
        }
    }
}
