import SceneKit
import UIKit

/// Soft HT SoftLaurelShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaurelShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJEDBlooms(on: root)
        addJEDStems(on: root)
        addJEDLeaves(on: root)
        addJEDBees(on: root)
        addJEDDew(on: root)
        addJEDGrass(on: root)
        addJEDButterfly(on: root)
        addJEDStone(on: root)
        addJEDSoil(on: root)
        addJEDCloth(on: root)
        addJEDBase(on: root)
        addJEDShadow(on: root)
        polishSoftLaurelShelfBarnMossCrestMaterials(on: root)
    }

    private static func addJEDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJEDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaurelShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEDStems(on root: SCNNode) {
        if root.childNode(withName: "htJEDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaurelShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJEDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaurelShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJEDBees(on root: SCNNode) {
        if root.childNode(withName: "htJEDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaurelShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEDDew(on root: SCNNode) {
        if root.childNode(withName: "htJEDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaurelShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJEDGrass(on root: SCNNode) {
        if root.childNode(withName: "htJEDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaurelShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJEDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJEDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaurelShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEDStone(on root: SCNNode) {
        if root.childNode(withName: "htJEDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaurelShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEDSoil(on root: SCNNode) {
        if root.childNode(withName: "htJEDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLaurelShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEDCloth(on root: SCNNode) {
        if root.childNode(withName: "htJEDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLaurelShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEDBase(on root: SCNNode) {
        if root.childNode(withName: "htJEDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLaurelShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEDShadow(on root: SCNNode) {
        if root.childNode(withName: "htJEDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLaurelShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaurelShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
