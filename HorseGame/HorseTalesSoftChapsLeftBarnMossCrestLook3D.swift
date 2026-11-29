import SceneKit
import UIKit

/// Soft HT SoftChapsLeftBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChapsLeftBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIHDBlooms(on: root)
        addIHDStems(on: root)
        addIHDLeaves(on: root)
        addIHDBees(on: root)
        addIHDDew(on: root)
        addIHDGrass(on: root)
        addIHDButterfly(on: root)
        addIHDStone(on: root)
        addIHDSoil(on: root)
        addIHDCloth(on: root)
        addIHDBase(on: root)
        addIHDShadow(on: root)
        polishSoftChapsLeftBarnMossCrestMaterials(on: root)
    }

    private static func addIHDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIHDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softChapsLeftBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHDStems(on root: SCNNode) {
        if root.childNode(withName: "htIHDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softChapsLeftBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIHDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softChapsLeftBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIHDBees(on root: SCNNode) {
        if root.childNode(withName: "htIHDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softChapsLeftBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHDDew(on root: SCNNode) {
        if root.childNode(withName: "htIHDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softChapsLeftBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIHDGrass(on root: SCNNode) {
        if root.childNode(withName: "htIHDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softChapsLeftBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIHDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIHDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softChapsLeftBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHDStone(on root: SCNNode) {
        if root.childNode(withName: "htIHDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softChapsLeftBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHDSoil(on root: SCNNode) {
        if root.childNode(withName: "htIHDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChapsLeftBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHDCloth(on root: SCNNode) {
        if root.childNode(withName: "htIHDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChapsLeftBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHDBase(on root: SCNNode) {
        if root.childNode(withName: "htIHDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChapsLeftBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHDShadow(on root: SCNNode) {
        if root.childNode(withName: "htIHDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChapsLeftBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChapsLeftBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
