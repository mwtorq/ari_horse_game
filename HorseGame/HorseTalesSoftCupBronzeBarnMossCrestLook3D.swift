import SceneKit
import UIKit

/// Soft HT SoftCupBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJCKBlooms(on: root)
        addJCKStems(on: root)
        addJCKLeaves(on: root)
        addJCKBees(on: root)
        addJCKDew(on: root)
        addJCKGrass(on: root)
        addJCKButterfly(on: root)
        addJCKStone(on: root)
        addJCKSoil(on: root)
        addJCKCloth(on: root)
        addJCKBase(on: root)
        addJCKShadow(on: root)
        polishSoftCupBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addJCKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJCKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCKStems(on root: SCNNode) {
        if root.childNode(withName: "htJCKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJCKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJCKBees(on root: SCNNode) {
        if root.childNode(withName: "htJCKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCKDew(on root: SCNNode) {
        if root.childNode(withName: "htJCKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJCKGrass(on root: SCNNode) {
        if root.childNode(withName: "htJCKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJCKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJCKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCKStone(on root: SCNNode) {
        if root.childNode(withName: "htJCKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCKSoil(on root: SCNNode) {
        if root.childNode(withName: "htJCKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCupBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCKCloth(on root: SCNNode) {
        if root.childNode(withName: "htJCKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCupBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCKBase(on root: SCNNode) {
        if root.childNode(withName: "htJCKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCupBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCKShadow(on root: SCNNode) {
        if root.childNode(withName: "htJCKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCupBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
