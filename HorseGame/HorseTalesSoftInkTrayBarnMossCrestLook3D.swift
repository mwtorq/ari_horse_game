import SceneKit
import UIKit

/// Soft HT SoftInkTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJMDBlooms(on: root)
        addJMDStems(on: root)
        addJMDLeaves(on: root)
        addJMDBees(on: root)
        addJMDDew(on: root)
        addJMDGrass(on: root)
        addJMDButterfly(on: root)
        addJMDStone(on: root)
        addJMDSoil(on: root)
        addJMDCloth(on: root)
        addJMDBase(on: root)
        addJMDShadow(on: root)
        polishSoftInkTrayBarnMossCrestMaterials(on: root)
    }

    private static func addJMDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJMDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMDStems(on root: SCNNode) {
        if root.childNode(withName: "htJMDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJMDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJMDBees(on root: SCNNode) {
        if root.childNode(withName: "htJMDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMDDew(on root: SCNNode) {
        if root.childNode(withName: "htJMDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJMDGrass(on root: SCNNode) {
        if root.childNode(withName: "htJMDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJMDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJMDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMDStone(on root: SCNNode) {
        if root.childNode(withName: "htJMDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMDSoil(on root: SCNNode) {
        if root.childNode(withName: "htJMDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softInkTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMDCloth(on root: SCNNode) {
        if root.childNode(withName: "htJMDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softInkTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMDBase(on root: SCNNode) {
        if root.childNode(withName: "htJMDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softInkTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMDShadow(on root: SCNNode) {
        if root.childNode(withName: "htJMDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softInkTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
