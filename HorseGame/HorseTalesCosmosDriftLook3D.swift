import SceneKit
import UIKit

/// Soft HT CosmosDrift accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCosmosDriftLook3D {

    static func applyAll(on root: SCNNode) {
        addCsdBlooms(on: root)
        addCsdStems(on: root)
        addCsdLeaves(on: root)
        addCsdBees(on: root)
        addCsdDew(on: root)
        addCsdGrass(on: root)
        addCsdButterfly(on: root)
        addCsdStone(on: root)
        addCsdSoil(on: root)
        addCsdCloth(on: root)
        addCsdBase(on: root)
        addCsdShadow(on: root)
        polishCosmosDriftMaterials(on: root)
    }

    private static func addCsdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCsdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsdBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.cosmosDriftBloom(index: i)
            b.position = SCNVector3(p.x + 0.3 + Float(i % 4) * 0.12, 0.28, p.z + -0.5 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCsdStems(on root: SCNNode) {
        if root.childNode(withName: "htCsdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsdStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.cosmosDriftStem(index: i)
            st.position = SCNVector3(p.x + 0.3 + Float(i % 4) * 0.12, 0.14, p.z + -0.5 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCsdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCsdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsdLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.cosmosDriftLeaf(index: i)
            l.position = SCNVector3(p.x + 0.25 + Float(i) * 0.12, 0.31000000000000005, p.z + -0.55)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCsdBees(on root: SCNNode) {
        if root.childNode(withName: "htCsdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsdBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.cosmosDriftBee(index: i)
            b.position = SCNVector3(p.x + 0.4 + Float(i) * 0.12, 0.38, p.z + -0.4)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCsdDew(on root: SCNNode) {
        if root.childNode(withName: "htCsdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsdDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.cosmosDriftDew(index: i)
            d.position = SCNVector3(p.x + 0.35 + Float(i) * 0.08, 0.16, p.z + -0.45)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCsdGrass(on root: SCNNode) {
        if root.childNode(withName: "htCsdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsdGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.cosmosDriftGrass(index: i)
            g.position = SCNVector3(p.x + 0.19999999999999998 + Float(i) * 0.1, 0.30000000000000004, p.z + -0.6)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCsdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCsdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsdButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.cosmosDriftButterfly(index: i)
            b.position = SCNVector3(p.x + 0.44999999999999996 + Float(i) * 0.2, 0.44, p.z + -0.35)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCsdStone(on root: SCNNode) {
        if root.childNode(withName: "htCsdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsdStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.cosmosDriftStone(index: i)
            st.position = SCNVector3(p.x + 0.15 + Float(i) * 0.18, 0.05, p.z + -0.35)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCsdSoil(on root: SCNNode) {
        if root.childNode(withName: "htCsdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsdSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.cosmosDriftSoil()
        so.position = SCNVector3(p.x + 0.44999999999999996, 0.03, p.z + -0.45)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addCsdCloth(on root: SCNNode) {
        if root.childNode(withName: "htCsdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsdCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.cosmosDriftCloth()
        c.position = SCNVector3(p.x + 0.44999999999999996, 0.04, p.z + -0.45)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addCsdBase(on root: SCNNode) {
        if root.childNode(withName: "htCsdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsdBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.cosmosDriftBase()
        b.position = SCNVector3(p.x + 0.44999999999999996, 0.01, p.z + -0.45)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addCsdShadow(on root: SCNNode) {
        if root.childNode(withName: "htCsdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsdShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.cosmosDriftShadow()
        sh.position = SCNVector3(p.x + 0.44999999999999996, 0.005, p.z + -0.45)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishCosmosDriftMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
