import SceneKit
import UIKit

/// Soft HT DuckweedMat accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesDuckweedMatLook3D {

    static func applyAll(on root: SCNNode) {
        addDwmBlooms(on: root)
        addDwmStems(on: root)
        addDwmLeaves(on: root)
        addDwmBees(on: root)
        addDwmDew(on: root)
        addDwmGrass(on: root)
        addDwmButterfly(on: root)
        addDwmStone(on: root)
        addDwmSoil(on: root)
        addDwmCloth(on: root)
        addDwmBase(on: root)
        addDwmShadow(on: root)
        polishDuckweedMatMaterials(on: root)
    }

    private static func addDwmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDwmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwmBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.duckweedMatBloom(index: i)
            b.position = SCNVector3(p.x + -0.9 + Float(i % 4) * 0.12, 0.04, p.z + -0.2 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDwmStems(on root: SCNNode) {
        if root.childNode(withName: "htDwmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwmStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.duckweedMatStem(index: i)
            st.position = SCNVector3(p.x + -0.9 + Float(i % 4) * 0.12, 0.02, p.z + -0.2 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDwmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDwmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwmLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.duckweedMatLeaf(index: i)
            l.position = SCNVector3(p.x + -0.9500000000000001 + Float(i) * 0.12, 0.07, p.z + -0.25)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDwmBees(on root: SCNNode) {
        if root.childNode(withName: "htDwmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwmBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.duckweedMatBee(index: i)
            b.position = SCNVector3(p.x + -0.8 + Float(i) * 0.12, 0.1, p.z + -0.1)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDwmDew(on root: SCNNode) {
        if root.childNode(withName: "htDwmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwmDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.duckweedMatDew(index: i)
            d.position = SCNVector3(p.x + -0.85 + Float(i) * 0.08, 0.03, p.z + -0.15000000000000002)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDwmGrass(on root: SCNNode) {
        if root.childNode(withName: "htDwmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwmGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.duckweedMatGrass(index: i)
            g.position = SCNVector3(p.x + -1.0 + Float(i) * 0.1, 0.06, p.z + -0.30000000000000004)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDwmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDwmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwmButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.duckweedMatButterfly(index: i)
            b.position = SCNVector3(p.x + -0.75 + Float(i) * 0.2, 0.16, p.z + -0.05000000000000002)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDwmStone(on root: SCNNode) {
        if root.childNode(withName: "htDwmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwmStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.duckweedMatStone(index: i)
            st.position = SCNVector3(p.x + -1.05 + Float(i) * 0.18, 0.05, p.z + -0.05000000000000002)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDwmSoil(on root: SCNNode) {
        if root.childNode(withName: "htDwmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwmSoil"
        let p = WorldCoords3D.place(.beach)
        let so = GeometryKit3D.duckweedMatSoil()
        so.position = SCNVector3(p.x + -0.75, 0.03, p.z + -0.15000000000000002)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addDwmCloth(on root: SCNNode) {
        if root.childNode(withName: "htDwmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwmCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.duckweedMatCloth()
        c.position = SCNVector3(p.x + -0.75, 0.04, p.z + -0.15000000000000002)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addDwmBase(on root: SCNNode) {
        if root.childNode(withName: "htDwmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwmBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.duckweedMatBase()
        b.position = SCNVector3(p.x + -0.75, 0.01, p.z + -0.15000000000000002)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addDwmShadow(on root: SCNNode) {
        if root.childNode(withName: "htDwmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwmShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.duckweedMatShadow()
        sh.position = SCNVector3(p.x + -0.75, 0.005, p.z + -0.15000000000000002)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishDuckweedMatMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
