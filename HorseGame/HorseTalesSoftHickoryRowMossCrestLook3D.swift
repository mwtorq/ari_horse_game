import SceneKit
import UIKit

/// Soft HT SoftHickoryRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHickoryRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addALHBlooms(on: root)
        addALHStems(on: root)
        addALHLeaves(on: root)
        addALHBees(on: root)
        addALHDew(on: root)
        addALHGrass(on: root)
        addALHButterfly(on: root)
        addALHStone(on: root)
        addALHSoil(on: root)
        addALHCloth(on: root)
        addALHBase(on: root)
        addALHShadow(on: root)
        polishSoftHickoryRowMossCrestMaterials(on: root)
    }

    private static func addALHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htALHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALHBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHickoryRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALHStems(on root: SCNNode) {
        if root.childNode(withName: "htALHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALHStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHickoryRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htALHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALHLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHickoryRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addALHBees(on root: SCNNode) {
        if root.childNode(withName: "htALHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALHBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHickoryRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALHDew(on root: SCNNode) {
        if root.childNode(withName: "htALHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALHDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHickoryRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addALHGrass(on root: SCNNode) {
        if root.childNode(withName: "htALHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALHGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHickoryRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addALHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htALHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALHButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHickoryRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALHStone(on root: SCNNode) {
        if root.childNode(withName: "htALHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALHStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHickoryRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALHSoil(on root: SCNNode) {
        if root.childNode(withName: "htALHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALHSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHickoryRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALHCloth(on root: SCNNode) {
        if root.childNode(withName: "htALHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALHCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHickoryRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALHBase(on root: SCNNode) {
        if root.childNode(withName: "htALHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALHBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHickoryRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALHShadow(on root: SCNNode) {
        if root.childNode(withName: "htALHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALHShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHickoryRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHickoryRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
