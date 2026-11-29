import SceneKit
import UIKit

/// Soft HT SoftHogPeanutMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHogPeanutMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addABCBlooms(on: root)
        addABCStems(on: root)
        addABCLeaves(on: root)
        addABCBees(on: root)
        addABCDew(on: root)
        addABCGrass(on: root)
        addABCButterfly(on: root)
        addABCStone(on: root)
        addABCSoil(on: root)
        addABCCloth(on: root)
        addABCBase(on: root)
        addABCShadow(on: root)
        polishSoftHogPeanutMossCrestMaterials(on: root)
    }

    private static func addABCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htABCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABCBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHogPeanutMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABCStems(on root: SCNNode) {
        if root.childNode(withName: "htABCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABCStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHogPeanutMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htABCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABCLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHogPeanutMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addABCBees(on root: SCNNode) {
        if root.childNode(withName: "htABCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABCBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHogPeanutMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABCDew(on root: SCNNode) {
        if root.childNode(withName: "htABCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABCDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHogPeanutMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addABCGrass(on root: SCNNode) {
        if root.childNode(withName: "htABCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABCGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHogPeanutMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addABCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htABCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABCButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHogPeanutMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABCStone(on root: SCNNode) {
        if root.childNode(withName: "htABCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABCStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHogPeanutMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABCSoil(on root: SCNNode) {
        if root.childNode(withName: "htABCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABCSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHogPeanutMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABCCloth(on root: SCNNode) {
        if root.childNode(withName: "htABCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABCCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHogPeanutMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABCBase(on root: SCNNode) {
        if root.childNode(withName: "htABCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABCBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHogPeanutMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABCShadow(on root: SCNNode) {
        if root.childNode(withName: "htABCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABCShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHogPeanutMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHogPeanutMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
