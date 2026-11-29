import SceneKit
import UIKit

/// Soft HT SoftHalterLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalterLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHSDBlooms(on: root)
        addHSDStems(on: root)
        addHSDLeaves(on: root)
        addHSDBees(on: root)
        addHSDDew(on: root)
        addHSDGrass(on: root)
        addHSDButterfly(on: root)
        addHSDStone(on: root)
        addHSDSoil(on: root)
        addHSDCloth(on: root)
        addHSDBase(on: root)
        addHSDShadow(on: root)
        polishSoftHalterLabelMossCrestMaterials(on: root)
    }

    private static func addHSDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHSDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalterLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSDStems(on root: SCNNode) {
        if root.childNode(withName: "htHSDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalterLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHSDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalterLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHSDBees(on root: SCNNode) {
        if root.childNode(withName: "htHSDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalterLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSDDew(on root: SCNNode) {
        if root.childNode(withName: "htHSDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalterLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHSDGrass(on root: SCNNode) {
        if root.childNode(withName: "htHSDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalterLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHSDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHSDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalterLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSDStone(on root: SCNNode) {
        if root.childNode(withName: "htHSDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalterLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSDSoil(on root: SCNNode) {
        if root.childNode(withName: "htHSDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHalterLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSDCloth(on root: SCNNode) {
        if root.childNode(withName: "htHSDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHalterLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSDBase(on root: SCNNode) {
        if root.childNode(withName: "htHSDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHalterLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSDShadow(on root: SCNNode) {
        if root.childNode(withName: "htHSDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHalterLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalterLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
