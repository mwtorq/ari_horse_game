import SceneKit
import UIKit

/// Soft HT SoftNailClipperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNailClipperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDZCBlooms(on: root)
        addDZCStems(on: root)
        addDZCLeaves(on: root)
        addDZCBees(on: root)
        addDZCDew(on: root)
        addDZCGrass(on: root)
        addDZCButterfly(on: root)
        addDZCStone(on: root)
        addDZCSoil(on: root)
        addDZCCloth(on: root)
        addDZCBase(on: root)
        addDZCShadow(on: root)
        polishSoftNailClipperMossCrestMaterials(on: root)
    }

    private static func addDZCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDZCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZCBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softNailClipperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZCStems(on root: SCNNode) {
        if root.childNode(withName: "htDZCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZCStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softNailClipperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDZCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZCLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softNailClipperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDZCBees(on root: SCNNode) {
        if root.childNode(withName: "htDZCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZCBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softNailClipperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZCDew(on root: SCNNode) {
        if root.childNode(withName: "htDZCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZCDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softNailClipperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDZCGrass(on root: SCNNode) {
        if root.childNode(withName: "htDZCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZCGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softNailClipperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDZCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDZCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZCButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softNailClipperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZCStone(on root: SCNNode) {
        if root.childNode(withName: "htDZCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZCStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softNailClipperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZCSoil(on root: SCNNode) {
        if root.childNode(withName: "htDZCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZCSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNailClipperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZCCloth(on root: SCNNode) {
        if root.childNode(withName: "htDZCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZCCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNailClipperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZCBase(on root: SCNNode) {
        if root.childNode(withName: "htDZCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZCBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNailClipperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZCShadow(on root: SCNNode) {
        if root.childNode(withName: "htDZCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZCShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNailClipperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNailClipperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
