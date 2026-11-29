import SceneKit
import UIKit

/// Soft HT SoftSalsifyRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSalsifyRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAJCBlooms(on: root)
        addAJCStems(on: root)
        addAJCLeaves(on: root)
        addAJCBees(on: root)
        addAJCDew(on: root)
        addAJCGrass(on: root)
        addAJCButterfly(on: root)
        addAJCStone(on: root)
        addAJCSoil(on: root)
        addAJCCloth(on: root)
        addAJCBase(on: root)
        addAJCShadow(on: root)
        polishSoftSalsifyRowMossCrestMaterials(on: root)
    }

    private static func addAJCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAJCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJCBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSalsifyRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJCStems(on root: SCNNode) {
        if root.childNode(withName: "htAJCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJCStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSalsifyRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAJCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJCLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSalsifyRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAJCBees(on root: SCNNode) {
        if root.childNode(withName: "htAJCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJCBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSalsifyRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJCDew(on root: SCNNode) {
        if root.childNode(withName: "htAJCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJCDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSalsifyRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAJCGrass(on root: SCNNode) {
        if root.childNode(withName: "htAJCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJCGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSalsifyRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAJCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAJCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJCButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSalsifyRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJCStone(on root: SCNNode) {
        if root.childNode(withName: "htAJCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJCStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSalsifyRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJCSoil(on root: SCNNode) {
        if root.childNode(withName: "htAJCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJCSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSalsifyRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJCCloth(on root: SCNNode) {
        if root.childNode(withName: "htAJCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJCCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSalsifyRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJCBase(on root: SCNNode) {
        if root.childNode(withName: "htAJCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJCBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSalsifyRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJCShadow(on root: SCNNode) {
        if root.childNode(withName: "htAJCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJCShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSalsifyRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSalsifyRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
