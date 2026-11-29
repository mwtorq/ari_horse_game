import SceneKit
import UIKit

/// Soft HT SoftHelmetShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIDDBlooms(on: root)
        addIDDStems(on: root)
        addIDDLeaves(on: root)
        addIDDBees(on: root)
        addIDDDew(on: root)
        addIDDGrass(on: root)
        addIDDButterfly(on: root)
        addIDDStone(on: root)
        addIDDSoil(on: root)
        addIDDCloth(on: root)
        addIDDBase(on: root)
        addIDDShadow(on: root)
        polishSoftHelmetShelfBarnMossCrestMaterials(on: root)
    }

    private static func addIDDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIDDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDDBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDDStems(on root: SCNNode) {
        if root.childNode(withName: "htIDDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDDStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIDDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDDLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIDDBees(on root: SCNNode) {
        if root.childNode(withName: "htIDDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDDBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDDDew(on root: SCNNode) {
        if root.childNode(withName: "htIDDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDDDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIDDGrass(on root: SCNNode) {
        if root.childNode(withName: "htIDDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDDGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIDDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIDDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDDButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDDStone(on root: SCNNode) {
        if root.childNode(withName: "htIDDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDDStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDDSoil(on root: SCNNode) {
        if root.childNode(withName: "htIDDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDDSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHelmetShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDDCloth(on root: SCNNode) {
        if root.childNode(withName: "htIDDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDDCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHelmetShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDDBase(on root: SCNNode) {
        if root.childNode(withName: "htIDDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDDBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHelmetShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDDShadow(on root: SCNNode) {
        if root.childNode(withName: "htIDDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDDShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHelmetShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
