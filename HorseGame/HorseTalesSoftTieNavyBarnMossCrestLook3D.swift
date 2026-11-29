import SceneKit
import UIKit

/// Soft HT SoftTieNavyBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTieNavyBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIMDBlooms(on: root)
        addIMDStems(on: root)
        addIMDLeaves(on: root)
        addIMDBees(on: root)
        addIMDDew(on: root)
        addIMDGrass(on: root)
        addIMDButterfly(on: root)
        addIMDStone(on: root)
        addIMDSoil(on: root)
        addIMDCloth(on: root)
        addIMDBase(on: root)
        addIMDShadow(on: root)
        polishSoftTieNavyBarnMossCrestMaterials(on: root)
    }

    private static func addIMDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIMDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMDBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softTieNavyBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMDStems(on root: SCNNode) {
        if root.childNode(withName: "htIMDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMDStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softTieNavyBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIMDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMDLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softTieNavyBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIMDBees(on root: SCNNode) {
        if root.childNode(withName: "htIMDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMDBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softTieNavyBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMDDew(on root: SCNNode) {
        if root.childNode(withName: "htIMDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMDDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softTieNavyBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIMDGrass(on root: SCNNode) {
        if root.childNode(withName: "htIMDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMDGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softTieNavyBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIMDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIMDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMDButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softTieNavyBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMDStone(on root: SCNNode) {
        if root.childNode(withName: "htIMDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMDStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softTieNavyBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMDSoil(on root: SCNNode) {
        if root.childNode(withName: "htIMDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMDSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTieNavyBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMDCloth(on root: SCNNode) {
        if root.childNode(withName: "htIMDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMDCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTieNavyBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMDBase(on root: SCNNode) {
        if root.childNode(withName: "htIMDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMDBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTieNavyBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMDShadow(on root: SCNNode) {
        if root.childNode(withName: "htIMDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMDShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTieNavyBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTieNavyBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
