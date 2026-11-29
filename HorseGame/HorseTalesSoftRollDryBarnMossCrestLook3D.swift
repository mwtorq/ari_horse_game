import SceneKit
import UIKit

/// Soft HT SoftRollDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJTDBlooms(on: root)
        addJTDStems(on: root)
        addJTDLeaves(on: root)
        addJTDBees(on: root)
        addJTDDew(on: root)
        addJTDGrass(on: root)
        addJTDButterfly(on: root)
        addJTDStone(on: root)
        addJTDSoil(on: root)
        addJTDCloth(on: root)
        addJTDBase(on: root)
        addJTDShadow(on: root)
        polishSoftRollDryBarnMossCrestMaterials(on: root)
    }

    private static func addJTDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJTDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTDStems(on root: SCNNode) {
        if root.childNode(withName: "htJTDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJTDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJTDBees(on root: SCNNode) {
        if root.childNode(withName: "htJTDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTDDew(on root: SCNNode) {
        if root.childNode(withName: "htJTDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJTDGrass(on root: SCNNode) {
        if root.childNode(withName: "htJTDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJTDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJTDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTDStone(on root: SCNNode) {
        if root.childNode(withName: "htJTDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTDSoil(on root: SCNNode) {
        if root.childNode(withName: "htJTDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRollDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTDCloth(on root: SCNNode) {
        if root.childNode(withName: "htJTDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRollDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTDBase(on root: SCNNode) {
        if root.childNode(withName: "htJTDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRollDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTDShadow(on root: SCNNode) {
        if root.childNode(withName: "htJTDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRollDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
