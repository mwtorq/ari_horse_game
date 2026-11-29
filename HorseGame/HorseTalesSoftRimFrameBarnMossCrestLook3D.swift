import SceneKit
import UIKit

/// Soft HT SoftRimFrameBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimFrameBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKIDBlooms(on: root)
        addKIDStems(on: root)
        addKIDLeaves(on: root)
        addKIDBees(on: root)
        addKIDDew(on: root)
        addKIDGrass(on: root)
        addKIDButterfly(on: root)
        addKIDStone(on: root)
        addKIDSoil(on: root)
        addKIDCloth(on: root)
        addKIDBase(on: root)
        addKIDShadow(on: root)
        polishSoftRimFrameBarnMossCrestMaterials(on: root)
    }

    private static func addKIDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKIDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIDBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimFrameBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIDStems(on root: SCNNode) {
        if root.childNode(withName: "htKIDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIDStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimFrameBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKIDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIDLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimFrameBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKIDBees(on root: SCNNode) {
        if root.childNode(withName: "htKIDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIDBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimFrameBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIDDew(on root: SCNNode) {
        if root.childNode(withName: "htKIDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIDDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimFrameBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKIDGrass(on root: SCNNode) {
        if root.childNode(withName: "htKIDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIDGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimFrameBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKIDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKIDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIDButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimFrameBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIDStone(on root: SCNNode) {
        if root.childNode(withName: "htKIDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIDStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimFrameBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIDSoil(on root: SCNNode) {
        if root.childNode(withName: "htKIDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIDSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRimFrameBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIDCloth(on root: SCNNode) {
        if root.childNode(withName: "htKIDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIDCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRimFrameBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIDBase(on root: SCNNode) {
        if root.childNode(withName: "htKIDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIDBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRimFrameBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIDShadow(on root: SCNNode) {
        if root.childNode(withName: "htKIDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIDShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRimFrameBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimFrameBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
