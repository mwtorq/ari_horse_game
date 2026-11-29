import SceneKit
import UIKit

/// Soft HT SoftScarfHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScarfHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEAHBlooms(on: root)
        addEAHStems(on: root)
        addEAHLeaves(on: root)
        addEAHBees(on: root)
        addEAHDew(on: root)
        addEAHGrass(on: root)
        addEAHButterfly(on: root)
        addEAHStone(on: root)
        addEAHSoil(on: root)
        addEAHCloth(on: root)
        addEAHBase(on: root)
        addEAHShadow(on: root)
        polishSoftScarfHookMossCrestMaterials(on: root)
    }

    private static func addEAHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEAHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softScarfHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAHStems(on root: SCNNode) {
        if root.childNode(withName: "htEAHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softScarfHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEAHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softScarfHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEAHBees(on root: SCNNode) {
        if root.childNode(withName: "htEAHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softScarfHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAHDew(on root: SCNNode) {
        if root.childNode(withName: "htEAHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softScarfHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEAHGrass(on root: SCNNode) {
        if root.childNode(withName: "htEAHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softScarfHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEAHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEAHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softScarfHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAHStone(on root: SCNNode) {
        if root.childNode(withName: "htEAHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softScarfHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAHSoil(on root: SCNNode) {
        if root.childNode(withName: "htEAHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softScarfHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAHCloth(on root: SCNNode) {
        if root.childNode(withName: "htEAHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softScarfHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAHBase(on root: SCNNode) {
        if root.childNode(withName: "htEAHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softScarfHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAHShadow(on root: SCNNode) {
        if root.childNode(withName: "htEAHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softScarfHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScarfHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
