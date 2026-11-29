import SceneKit
import UIKit

/// Soft HT SoftCentrifugeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCentrifugeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGCCBlooms(on: root)
        addGCCStems(on: root)
        addGCCLeaves(on: root)
        addGCCBees(on: root)
        addGCCDew(on: root)
        addGCCGrass(on: root)
        addGCCButterfly(on: root)
        addGCCStone(on: root)
        addGCCSoil(on: root)
        addGCCCloth(on: root)
        addGCCBase(on: root)
        addGCCShadow(on: root)
        polishSoftCentrifugeBarnMossCrestMaterials(on: root)
    }

    private static func addGCCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGCCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCCBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCentrifugeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCCStems(on root: SCNNode) {
        if root.childNode(withName: "htGCCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCCStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCentrifugeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGCCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCCLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCentrifugeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGCCBees(on root: SCNNode) {
        if root.childNode(withName: "htGCCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCCBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCentrifugeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCCDew(on root: SCNNode) {
        if root.childNode(withName: "htGCCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCCDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCentrifugeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGCCGrass(on root: SCNNode) {
        if root.childNode(withName: "htGCCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCCGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCentrifugeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGCCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGCCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCCButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCentrifugeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCCStone(on root: SCNNode) {
        if root.childNode(withName: "htGCCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCCStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCentrifugeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCCSoil(on root: SCNNode) {
        if root.childNode(withName: "htGCCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCCSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCentrifugeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCCCloth(on root: SCNNode) {
        if root.childNode(withName: "htGCCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCCCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCentrifugeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCCBase(on root: SCNNode) {
        if root.childNode(withName: "htGCCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCCBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCentrifugeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCCShadow(on root: SCNNode) {
        if root.childNode(withName: "htGCCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCCShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCentrifugeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCentrifugeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
