import SceneKit
import UIKit

/// Soft HT SoftThreadSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJZDBlooms(on: root)
        addJZDStems(on: root)
        addJZDLeaves(on: root)
        addJZDBees(on: root)
        addJZDDew(on: root)
        addJZDGrass(on: root)
        addJZDButterfly(on: root)
        addJZDStone(on: root)
        addJZDSoil(on: root)
        addJZDCloth(on: root)
        addJZDBase(on: root)
        addJZDShadow(on: root)
        polishSoftThreadSignBarnMossCrestMaterials(on: root)
    }

    private static func addJZDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJZDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZDBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZDStems(on root: SCNNode) {
        if root.childNode(withName: "htJZDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZDStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJZDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZDLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJZDBees(on root: SCNNode) {
        if root.childNode(withName: "htJZDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZDBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZDDew(on root: SCNNode) {
        if root.childNode(withName: "htJZDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZDDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJZDGrass(on root: SCNNode) {
        if root.childNode(withName: "htJZDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZDGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJZDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJZDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZDButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZDStone(on root: SCNNode) {
        if root.childNode(withName: "htJZDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZDStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZDSoil(on root: SCNNode) {
        if root.childNode(withName: "htJZDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZDSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softThreadSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZDCloth(on root: SCNNode) {
        if root.childNode(withName: "htJZDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZDCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softThreadSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZDBase(on root: SCNNode) {
        if root.childNode(withName: "htJZDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZDBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softThreadSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZDShadow(on root: SCNNode) {
        if root.childNode(withName: "htJZDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZDShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softThreadSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
