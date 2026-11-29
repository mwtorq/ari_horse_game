import SceneKit
import UIKit

/// Soft HT SoftNectarineRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNectarineRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAKCBlooms(on: root)
        addAKCStems(on: root)
        addAKCLeaves(on: root)
        addAKCBees(on: root)
        addAKCDew(on: root)
        addAKCGrass(on: root)
        addAKCButterfly(on: root)
        addAKCStone(on: root)
        addAKCSoil(on: root)
        addAKCCloth(on: root)
        addAKCBase(on: root)
        addAKCShadow(on: root)
        polishSoftNectarineRowMossCrestMaterials(on: root)
    }

    private static func addAKCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAKCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softNectarineRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKCStems(on root: SCNNode) {
        if root.childNode(withName: "htAKCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softNectarineRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAKCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softNectarineRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAKCBees(on root: SCNNode) {
        if root.childNode(withName: "htAKCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softNectarineRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKCDew(on root: SCNNode) {
        if root.childNode(withName: "htAKCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softNectarineRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAKCGrass(on root: SCNNode) {
        if root.childNode(withName: "htAKCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softNectarineRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAKCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAKCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softNectarineRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKCStone(on root: SCNNode) {
        if root.childNode(withName: "htAKCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softNectarineRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKCSoil(on root: SCNNode) {
        if root.childNode(withName: "htAKCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNectarineRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKCCloth(on root: SCNNode) {
        if root.childNode(withName: "htAKCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNectarineRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKCBase(on root: SCNNode) {
        if root.childNode(withName: "htAKCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNectarineRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKCShadow(on root: SCNNode) {
        if root.childNode(withName: "htAKCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNectarineRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNectarineRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
