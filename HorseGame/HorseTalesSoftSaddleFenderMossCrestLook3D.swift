import SceneKit
import UIKit

/// Soft HT SoftSaddleFenderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleFenderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHPDBlooms(on: root)
        addHPDStems(on: root)
        addHPDLeaves(on: root)
        addHPDBees(on: root)
        addHPDDew(on: root)
        addHPDGrass(on: root)
        addHPDButterfly(on: root)
        addHPDStone(on: root)
        addHPDSoil(on: root)
        addHPDCloth(on: root)
        addHPDBase(on: root)
        addHPDShadow(on: root)
        polishSoftSaddleFenderMossCrestMaterials(on: root)
    }

    private static func addHPDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHPDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleFenderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPDStems(on root: SCNNode) {
        if root.childNode(withName: "htHPDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleFenderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHPDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleFenderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHPDBees(on root: SCNNode) {
        if root.childNode(withName: "htHPDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleFenderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPDDew(on root: SCNNode) {
        if root.childNode(withName: "htHPDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleFenderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHPDGrass(on root: SCNNode) {
        if root.childNode(withName: "htHPDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleFenderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHPDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHPDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleFenderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPDStone(on root: SCNNode) {
        if root.childNode(withName: "htHPDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleFenderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPDSoil(on root: SCNNode) {
        if root.childNode(withName: "htHPDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSaddleFenderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPDCloth(on root: SCNNode) {
        if root.childNode(withName: "htHPDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSaddleFenderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPDBase(on root: SCNNode) {
        if root.childNode(withName: "htHPDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSaddleFenderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPDShadow(on root: SCNNode) {
        if root.childNode(withName: "htHPDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSaddleFenderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleFenderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
