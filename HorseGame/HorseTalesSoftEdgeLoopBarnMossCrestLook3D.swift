import SceneKit
import UIKit

/// Soft HT SoftEdgeLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgeLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKKRBlooms(on: root)
        addKKRStems(on: root)
        addKKRLeaves(on: root)
        addKKRBees(on: root)
        addKKRDew(on: root)
        addKKRGrass(on: root)
        addKKRButterfly(on: root)
        addKKRStone(on: root)
        addKKRSoil(on: root)
        addKKRCloth(on: root)
        addKKRBase(on: root)
        addKKRShadow(on: root)
        polishSoftEdgeLoopBarnMossCrestMaterials(on: root)
    }

    private static func addKKRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKKRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKRBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgeLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKRStems(on root: SCNNode) {
        if root.childNode(withName: "htKKRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKRStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgeLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKKRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKRLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgeLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKKRBees(on root: SCNNode) {
        if root.childNode(withName: "htKKRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKRBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgeLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKRDew(on root: SCNNode) {
        if root.childNode(withName: "htKKRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKRDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgeLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKKRGrass(on root: SCNNode) {
        if root.childNode(withName: "htKKRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKRGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgeLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKKRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKKRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKRButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgeLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKRStone(on root: SCNNode) {
        if root.childNode(withName: "htKKRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKRStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgeLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKRSoil(on root: SCNNode) {
        if root.childNode(withName: "htKKRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKRSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEdgeLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKRCloth(on root: SCNNode) {
        if root.childNode(withName: "htKKRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKRCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEdgeLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKRBase(on root: SCNNode) {
        if root.childNode(withName: "htKKRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKRBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEdgeLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKRShadow(on root: SCNNode) {
        if root.childNode(withName: "htKKRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKRShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEdgeLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgeLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
