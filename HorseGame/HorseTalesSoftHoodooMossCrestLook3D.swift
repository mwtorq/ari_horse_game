import SceneKit
import UIKit

/// Soft HT SoftHoodooMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoodooMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJueBlooms(on: root)
        addJueStems(on: root)
        addJueLeaves(on: root)
        addJueBees(on: root)
        addJueDew(on: root)
        addJueGrass(on: root)
        addJueButterfly(on: root)
        addJueStone(on: root)
        addJueSoil(on: root)
        addJueCloth(on: root)
        addJueBase(on: root)
        addJueShadow(on: root)
        polishSoftHoodooMossCrestMaterials(on: root)
    }

    private static func addJueBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJueBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJueBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoodooMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJueStems(on root: SCNNode) {
        if root.childNode(withName: "htJueStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJueStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoodooMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJueLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJueLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJueLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoodooMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJueBees(on root: SCNNode) {
        if root.childNode(withName: "htJueBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJueBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoodooMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJueDew(on root: SCNNode) {
        if root.childNode(withName: "htJueDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJueDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoodooMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJueGrass(on root: SCNNode) {
        if root.childNode(withName: "htJueGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJueGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoodooMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJueButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJueButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJueButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoodooMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJueStone(on root: SCNNode) {
        if root.childNode(withName: "htJueStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJueStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoodooMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJueSoil(on root: SCNNode) {
        if root.childNode(withName: "htJueSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJueSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHoodooMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJueCloth(on root: SCNNode) {
        if root.childNode(withName: "htJueCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJueCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHoodooMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJueBase(on root: SCNNode) {
        if root.childNode(withName: "htJueBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJueBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHoodooMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJueShadow(on root: SCNNode) {
        if root.childNode(withName: "htJueShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJueShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHoodooMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoodooMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
