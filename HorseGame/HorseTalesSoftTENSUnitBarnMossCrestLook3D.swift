import SceneKit
import UIKit

/// Soft HT SoftTENSUnitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTENSUnitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGIDBlooms(on: root)
        addGIDStems(on: root)
        addGIDLeaves(on: root)
        addGIDBees(on: root)
        addGIDDew(on: root)
        addGIDGrass(on: root)
        addGIDButterfly(on: root)
        addGIDStone(on: root)
        addGIDSoil(on: root)
        addGIDCloth(on: root)
        addGIDBase(on: root)
        addGIDShadow(on: root)
        polishSoftTENSUnitBarnMossCrestMaterials(on: root)
    }

    private static func addGIDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGIDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTENSUnitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIDStems(on root: SCNNode) {
        if root.childNode(withName: "htGIDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTENSUnitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGIDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTENSUnitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGIDBees(on root: SCNNode) {
        if root.childNode(withName: "htGIDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTENSUnitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIDDew(on root: SCNNode) {
        if root.childNode(withName: "htGIDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTENSUnitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGIDGrass(on root: SCNNode) {
        if root.childNode(withName: "htGIDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTENSUnitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGIDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGIDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTENSUnitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIDStone(on root: SCNNode) {
        if root.childNode(withName: "htGIDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTENSUnitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIDSoil(on root: SCNNode) {
        if root.childNode(withName: "htGIDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTENSUnitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIDCloth(on root: SCNNode) {
        if root.childNode(withName: "htGIDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTENSUnitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIDBase(on root: SCNNode) {
        if root.childNode(withName: "htGIDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTENSUnitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIDShadow(on root: SCNNode) {
        if root.childNode(withName: "htGIDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTENSUnitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTENSUnitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
