import SceneKit
import UIKit

/// Soft HT SoftBreechesSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreechesSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIHXBlooms(on: root)
        addIHXStems(on: root)
        addIHXLeaves(on: root)
        addIHXBees(on: root)
        addIHXDew(on: root)
        addIHXGrass(on: root)
        addIHXButterfly(on: root)
        addIHXStone(on: root)
        addIHXSoil(on: root)
        addIHXCloth(on: root)
        addIHXBase(on: root)
        addIHXShadow(on: root)
        polishSoftBreechesSprayMossCrestMaterials(on: root)
    }

    private static func addIHXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIHXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHXBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreechesSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHXStems(on root: SCNNode) {
        if root.childNode(withName: "htIHXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHXStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreechesSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIHXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHXLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreechesSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIHXBees(on root: SCNNode) {
        if root.childNode(withName: "htIHXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHXBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreechesSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHXDew(on root: SCNNode) {
        if root.childNode(withName: "htIHXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHXDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreechesSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIHXGrass(on root: SCNNode) {
        if root.childNode(withName: "htIHXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHXGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreechesSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIHXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIHXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHXButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreechesSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHXStone(on root: SCNNode) {
        if root.childNode(withName: "htIHXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHXStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreechesSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHXSoil(on root: SCNNode) {
        if root.childNode(withName: "htIHXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHXSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBreechesSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHXCloth(on root: SCNNode) {
        if root.childNode(withName: "htIHXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHXCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBreechesSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHXBase(on root: SCNNode) {
        if root.childNode(withName: "htIHXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHXBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBreechesSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHXShadow(on root: SCNNode) {
        if root.childNode(withName: "htIHXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHXShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBreechesSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreechesSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
