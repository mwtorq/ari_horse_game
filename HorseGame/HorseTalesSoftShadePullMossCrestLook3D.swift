import SceneKit
import UIKit

/// Soft HT SoftShadePullMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShadePullMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDZXBlooms(on: root)
        addDZXStems(on: root)
        addDZXLeaves(on: root)
        addDZXBees(on: root)
        addDZXDew(on: root)
        addDZXGrass(on: root)
        addDZXButterfly(on: root)
        addDZXStone(on: root)
        addDZXSoil(on: root)
        addDZXCloth(on: root)
        addDZXBase(on: root)
        addDZXShadow(on: root)
        polishSoftShadePullMossCrestMaterials(on: root)
    }

    private static func addDZXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDZXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZXBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softShadePullMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZXStems(on root: SCNNode) {
        if root.childNode(withName: "htDZXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZXStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softShadePullMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDZXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZXLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softShadePullMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDZXBees(on root: SCNNode) {
        if root.childNode(withName: "htDZXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZXBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softShadePullMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZXDew(on root: SCNNode) {
        if root.childNode(withName: "htDZXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZXDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softShadePullMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDZXGrass(on root: SCNNode) {
        if root.childNode(withName: "htDZXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZXGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softShadePullMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDZXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDZXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZXButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softShadePullMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZXStone(on root: SCNNode) {
        if root.childNode(withName: "htDZXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZXStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softShadePullMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZXSoil(on root: SCNNode) {
        if root.childNode(withName: "htDZXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZXSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShadePullMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZXCloth(on root: SCNNode) {
        if root.childNode(withName: "htDZXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZXCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShadePullMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZXBase(on root: SCNNode) {
        if root.childNode(withName: "htDZXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZXBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShadePullMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZXShadow(on root: SCNNode) {
        if root.childNode(withName: "htDZXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZXShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShadePullMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShadePullMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
