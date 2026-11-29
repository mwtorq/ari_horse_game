import SceneKit
import UIKit

/// Soft HT SoftRueCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRueCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRueBlooms(on: root)
        addRueStems(on: root)
        addRueLeaves(on: root)
        addRueBees(on: root)
        addRueDew(on: root)
        addRueGrass(on: root)
        addRueButterfly(on: root)
        addRueStone(on: root)
        addRueSoil(on: root)
        addRueCloth(on: root)
        addRueBase(on: root)
        addRueShadow(on: root)
        polishSoftRueCrestMaterials(on: root)
    }

    private static func addRueBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRueBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRueBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRueCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRueStems(on root: SCNNode) {
        if root.childNode(withName: "htRueStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRueStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRueCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRueLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRueLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRueLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRueCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRueBees(on root: SCNNode) {
        if root.childNode(withName: "htRueBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRueBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRueCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRueDew(on root: SCNNode) {
        if root.childNode(withName: "htRueDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRueDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRueCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRueGrass(on root: SCNNode) {
        if root.childNode(withName: "htRueGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRueGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRueCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRueButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRueButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRueButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRueCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRueStone(on root: SCNNode) {
        if root.childNode(withName: "htRueStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRueStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRueCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRueSoil(on root: SCNNode) {
        if root.childNode(withName: "htRueSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRueSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRueCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRueCloth(on root: SCNNode) {
        if root.childNode(withName: "htRueCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRueCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRueCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRueBase(on root: SCNNode) {
        if root.childNode(withName: "htRueBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRueBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRueCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRueShadow(on root: SCNNode) {
        if root.childNode(withName: "htRueShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRueShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRueCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRueCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
