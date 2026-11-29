import SceneKit
import UIKit

/// Soft HT SoftScrollSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJJDBlooms(on: root)
        addJJDStems(on: root)
        addJJDLeaves(on: root)
        addJJDBees(on: root)
        addJJDDew(on: root)
        addJJDGrass(on: root)
        addJJDButterfly(on: root)
        addJJDStone(on: root)
        addJJDSoil(on: root)
        addJJDCloth(on: root)
        addJJDBase(on: root)
        addJJDShadow(on: root)
        polishSoftScrollSignBarnMossCrestMaterials(on: root)
    }

    private static func addJJDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJJDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJDBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJDStems(on root: SCNNode) {
        if root.childNode(withName: "htJJDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJDStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJJDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJDLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJJDBees(on root: SCNNode) {
        if root.childNode(withName: "htJJDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJDBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJDDew(on root: SCNNode) {
        if root.childNode(withName: "htJJDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJDDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJJDGrass(on root: SCNNode) {
        if root.childNode(withName: "htJJDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJDGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJJDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJJDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJDButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJDStone(on root: SCNNode) {
        if root.childNode(withName: "htJJDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJDStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJDSoil(on root: SCNNode) {
        if root.childNode(withName: "htJJDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJDSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softScrollSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJDCloth(on root: SCNNode) {
        if root.childNode(withName: "htJJDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJDCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softScrollSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJDBase(on root: SCNNode) {
        if root.childNode(withName: "htJJDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJDBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softScrollSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJDShadow(on root: SCNNode) {
        if root.childNode(withName: "htJJDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJDShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softScrollSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
