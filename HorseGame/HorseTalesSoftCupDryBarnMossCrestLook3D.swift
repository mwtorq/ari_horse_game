import SceneKit
import UIKit

/// Soft HT SoftCupDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJDDBlooms(on: root)
        addJDDStems(on: root)
        addJDDLeaves(on: root)
        addJDDBees(on: root)
        addJDDDew(on: root)
        addJDDGrass(on: root)
        addJDDButterfly(on: root)
        addJDDStone(on: root)
        addJDDSoil(on: root)
        addJDDCloth(on: root)
        addJDDBase(on: root)
        addJDDShadow(on: root)
        polishSoftCupDryBarnMossCrestMaterials(on: root)
    }

    private static func addJDDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJDDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDDStems(on root: SCNNode) {
        if root.childNode(withName: "htJDDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJDDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJDDBees(on root: SCNNode) {
        if root.childNode(withName: "htJDDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDDDew(on root: SCNNode) {
        if root.childNode(withName: "htJDDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJDDGrass(on root: SCNNode) {
        if root.childNode(withName: "htJDDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJDDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJDDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDDStone(on root: SCNNode) {
        if root.childNode(withName: "htJDDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDDSoil(on root: SCNNode) {
        if root.childNode(withName: "htJDDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCupDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDDCloth(on root: SCNNode) {
        if root.childNode(withName: "htJDDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCupDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDDBase(on root: SCNNode) {
        if root.childNode(withName: "htJDDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCupDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDDShadow(on root: SCNNode) {
        if root.childNode(withName: "htJDDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCupDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
