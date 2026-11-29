import SceneKit
import UIKit

/// Soft HT SoftNeedleLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKDHBlooms(on: root)
        addKDHStems(on: root)
        addKDHLeaves(on: root)
        addKDHBees(on: root)
        addKDHDew(on: root)
        addKDHGrass(on: root)
        addKDHButterfly(on: root)
        addKDHStone(on: root)
        addKDHSoil(on: root)
        addKDHCloth(on: root)
        addKDHBase(on: root)
        addKDHShadow(on: root)
        polishSoftNeedleLoopBarnMossCrestMaterials(on: root)
    }

    private static func addKDHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKDHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDHStems(on root: SCNNode) {
        if root.childNode(withName: "htKDHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKDHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKDHBees(on root: SCNNode) {
        if root.childNode(withName: "htKDHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDHDew(on root: SCNNode) {
        if root.childNode(withName: "htKDHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKDHGrass(on root: SCNNode) {
        if root.childNode(withName: "htKDHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKDHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKDHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDHStone(on root: SCNNode) {
        if root.childNode(withName: "htKDHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDHSoil(on root: SCNNode) {
        if root.childNode(withName: "htKDHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNeedleLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDHCloth(on root: SCNNode) {
        if root.childNode(withName: "htKDHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNeedleLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDHBase(on root: SCNNode) {
        if root.childNode(withName: "htKDHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNeedleLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDHShadow(on root: SCNNode) {
        if root.childNode(withName: "htKDHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNeedleLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
