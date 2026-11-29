import SceneKit
import UIKit

/// Soft HT SoftAleppoCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAleppoCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAlsBlooms(on: root)
        addAlsStems(on: root)
        addAlsLeaves(on: root)
        addAlsBees(on: root)
        addAlsDew(on: root)
        addAlsGrass(on: root)
        addAlsButterfly(on: root)
        addAlsStone(on: root)
        addAlsSoil(on: root)
        addAlsCloth(on: root)
        addAlsBase(on: root)
        addAlsShadow(on: root)
        polishSoftAleppoCrestMaterials(on: root)
    }

    private static func addAlsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAlsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlsBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softAleppoCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAlsStems(on root: SCNNode) {
        if root.childNode(withName: "htAlsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlsStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softAleppoCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAlsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAlsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlsLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softAleppoCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAlsBees(on root: SCNNode) {
        if root.childNode(withName: "htAlsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlsBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softAleppoCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAlsDew(on root: SCNNode) {
        if root.childNode(withName: "htAlsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlsDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softAleppoCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAlsGrass(on root: SCNNode) {
        if root.childNode(withName: "htAlsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlsGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softAleppoCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAlsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAlsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlsButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softAleppoCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAlsStone(on root: SCNNode) {
        if root.childNode(withName: "htAlsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlsStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softAleppoCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAlsSoil(on root: SCNNode) {
        if root.childNode(withName: "htAlsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlsSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAleppoCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAlsCloth(on root: SCNNode) {
        if root.childNode(withName: "htAlsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlsCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAleppoCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAlsBase(on root: SCNNode) {
        if root.childNode(withName: "htAlsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlsBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAleppoCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAlsShadow(on root: SCNNode) {
        if root.childNode(withName: "htAlsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlsShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAleppoCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAleppoCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
