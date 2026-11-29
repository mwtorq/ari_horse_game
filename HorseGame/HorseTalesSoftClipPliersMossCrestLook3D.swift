import SceneKit
import UIKit

/// Soft HT SoftClipPliersMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClipPliersMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addESXBlooms(on: root)
        addESXStems(on: root)
        addESXLeaves(on: root)
        addESXBees(on: root)
        addESXDew(on: root)
        addESXGrass(on: root)
        addESXButterfly(on: root)
        addESXStone(on: root)
        addESXSoil(on: root)
        addESXCloth(on: root)
        addESXBase(on: root)
        addESXShadow(on: root)
        polishSoftClipPliersMossCrestMaterials(on: root)
    }

    private static func addESXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htESXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softClipPliersMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESXStems(on root: SCNNode) {
        if root.childNode(withName: "htESXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softClipPliersMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htESXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softClipPliersMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addESXBees(on root: SCNNode) {
        if root.childNode(withName: "htESXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softClipPliersMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESXDew(on root: SCNNode) {
        if root.childNode(withName: "htESXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softClipPliersMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addESXGrass(on root: SCNNode) {
        if root.childNode(withName: "htESXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softClipPliersMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addESXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htESXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softClipPliersMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESXStone(on root: SCNNode) {
        if root.childNode(withName: "htESXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softClipPliersMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESXSoil(on root: SCNNode) {
        if root.childNode(withName: "htESXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softClipPliersMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESXCloth(on root: SCNNode) {
        if root.childNode(withName: "htESXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softClipPliersMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESXBase(on root: SCNNode) {
        if root.childNode(withName: "htESXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softClipPliersMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESXShadow(on root: SCNNode) {
        if root.childNode(withName: "htESXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softClipPliersMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClipPliersMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
