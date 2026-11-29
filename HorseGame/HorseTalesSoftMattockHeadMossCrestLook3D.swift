import SceneKit
import UIKit

/// Soft HT SoftMattockHeadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMattockHeadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDKXBlooms(on: root)
        addDKXStems(on: root)
        addDKXLeaves(on: root)
        addDKXBees(on: root)
        addDKXDew(on: root)
        addDKXGrass(on: root)
        addDKXButterfly(on: root)
        addDKXStone(on: root)
        addDKXSoil(on: root)
        addDKXCloth(on: root)
        addDKXBase(on: root)
        addDKXShadow(on: root)
        polishSoftMattockHeadMossCrestMaterials(on: root)
    }

    private static func addDKXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDKXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKXBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMattockHeadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKXStems(on root: SCNNode) {
        if root.childNode(withName: "htDKXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKXStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMattockHeadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDKXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKXLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMattockHeadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDKXBees(on root: SCNNode) {
        if root.childNode(withName: "htDKXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKXBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMattockHeadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKXDew(on root: SCNNode) {
        if root.childNode(withName: "htDKXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKXDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMattockHeadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDKXGrass(on root: SCNNode) {
        if root.childNode(withName: "htDKXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKXGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMattockHeadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDKXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDKXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKXButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMattockHeadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKXStone(on root: SCNNode) {
        if root.childNode(withName: "htDKXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKXStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMattockHeadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKXSoil(on root: SCNNode) {
        if root.childNode(withName: "htDKXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKXSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMattockHeadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKXCloth(on root: SCNNode) {
        if root.childNode(withName: "htDKXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKXCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMattockHeadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKXBase(on root: SCNNode) {
        if root.childNode(withName: "htDKXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKXBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMattockHeadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKXShadow(on root: SCNNode) {
        if root.childNode(withName: "htDKXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKXShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMattockHeadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMattockHeadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
