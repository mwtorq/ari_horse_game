import SceneKit
import UIKit

/// Soft HT SoftLeafBlowerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeafBlowerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDOVBlooms(on: root)
        addDOVStems(on: root)
        addDOVLeaves(on: root)
        addDOVBees(on: root)
        addDOVDew(on: root)
        addDOVGrass(on: root)
        addDOVButterfly(on: root)
        addDOVStone(on: root)
        addDOVSoil(on: root)
        addDOVCloth(on: root)
        addDOVBase(on: root)
        addDOVShadow(on: root)
        polishSoftLeafBlowerMossCrestMaterials(on: root)
    }

    private static func addDOVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDOVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOVBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeafBlowerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOVStems(on root: SCNNode) {
        if root.childNode(withName: "htDOVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOVStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeafBlowerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDOVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOVLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeafBlowerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDOVBees(on root: SCNNode) {
        if root.childNode(withName: "htDOVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOVBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeafBlowerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOVDew(on root: SCNNode) {
        if root.childNode(withName: "htDOVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOVDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeafBlowerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDOVGrass(on root: SCNNode) {
        if root.childNode(withName: "htDOVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOVGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeafBlowerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDOVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDOVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOVButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeafBlowerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOVStone(on root: SCNNode) {
        if root.childNode(withName: "htDOVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOVStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeafBlowerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOVSoil(on root: SCNNode) {
        if root.childNode(withName: "htDOVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOVSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLeafBlowerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOVCloth(on root: SCNNode) {
        if root.childNode(withName: "htDOVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOVCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLeafBlowerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOVBase(on root: SCNNode) {
        if root.childNode(withName: "htDOVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOVBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLeafBlowerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOVShadow(on root: SCNNode) {
        if root.childNode(withName: "htDOVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOVShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLeafBlowerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeafBlowerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
