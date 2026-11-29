import SceneKit
import UIKit

/// Soft HT SoftEmblemShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmblemShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJUDBlooms(on: root)
        addJUDStems(on: root)
        addJUDLeaves(on: root)
        addJUDBees(on: root)
        addJUDDew(on: root)
        addJUDGrass(on: root)
        addJUDButterfly(on: root)
        addJUDStone(on: root)
        addJUDSoil(on: root)
        addJUDCloth(on: root)
        addJUDBase(on: root)
        addJUDShadow(on: root)
        polishSoftEmblemShelfBarnMossCrestMaterials(on: root)
    }

    private static func addJUDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJUDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmblemShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUDStems(on root: SCNNode) {
        if root.childNode(withName: "htJUDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmblemShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJUDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmblemShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJUDBees(on root: SCNNode) {
        if root.childNode(withName: "htJUDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmblemShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUDDew(on root: SCNNode) {
        if root.childNode(withName: "htJUDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmblemShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJUDGrass(on root: SCNNode) {
        if root.childNode(withName: "htJUDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmblemShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJUDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJUDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmblemShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUDStone(on root: SCNNode) {
        if root.childNode(withName: "htJUDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmblemShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUDSoil(on root: SCNNode) {
        if root.childNode(withName: "htJUDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEmblemShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUDCloth(on root: SCNNode) {
        if root.childNode(withName: "htJUDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEmblemShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUDBase(on root: SCNNode) {
        if root.childNode(withName: "htJUDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEmblemShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUDShadow(on root: SCNNode) {
        if root.childNode(withName: "htJUDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEmblemShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmblemShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
