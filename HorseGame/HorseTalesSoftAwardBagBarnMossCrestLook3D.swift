import SceneKit
import UIKit

/// Soft HT SoftAwardBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAwardBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJADBlooms(on: root)
        addJADStems(on: root)
        addJADLeaves(on: root)
        addJADBees(on: root)
        addJADDew(on: root)
        addJADGrass(on: root)
        addJADButterfly(on: root)
        addJADStone(on: root)
        addJADSoil(on: root)
        addJADCloth(on: root)
        addJADBase(on: root)
        addJADShadow(on: root)
        polishSoftAwardBagBarnMossCrestMaterials(on: root)
    }

    private static func addJADBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJADBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJADBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softAwardBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJADStems(on root: SCNNode) {
        if root.childNode(withName: "htJADStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJADStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softAwardBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJADLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJADLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJADLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softAwardBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJADBees(on root: SCNNode) {
        if root.childNode(withName: "htJADBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJADBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softAwardBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJADDew(on root: SCNNode) {
        if root.childNode(withName: "htJADDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJADDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softAwardBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJADGrass(on root: SCNNode) {
        if root.childNode(withName: "htJADGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJADGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softAwardBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJADButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJADButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJADButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softAwardBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJADStone(on root: SCNNode) {
        if root.childNode(withName: "htJADStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJADStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softAwardBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJADSoil(on root: SCNNode) {
        if root.childNode(withName: "htJADSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJADSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAwardBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJADCloth(on root: SCNNode) {
        if root.childNode(withName: "htJADCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJADCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAwardBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJADBase(on root: SCNNode) {
        if root.childNode(withName: "htJADBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJADBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAwardBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJADShadow(on root: SCNNode) {
        if root.childNode(withName: "htJADShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJADShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAwardBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAwardBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
