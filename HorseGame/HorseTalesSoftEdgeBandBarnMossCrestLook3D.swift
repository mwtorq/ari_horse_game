import SceneKit
import UIKit

/// Soft HT SoftEdgeBandBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgeBandBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKKMBlooms(on: root)
        addKKMStems(on: root)
        addKKMLeaves(on: root)
        addKKMBees(on: root)
        addKKMDew(on: root)
        addKKMGrass(on: root)
        addKKMButterfly(on: root)
        addKKMStone(on: root)
        addKKMSoil(on: root)
        addKKMCloth(on: root)
        addKKMBase(on: root)
        addKKMShadow(on: root)
        polishSoftEdgeBandBarnMossCrestMaterials(on: root)
    }

    private static func addKKMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKKMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgeBandBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKMStems(on root: SCNNode) {
        if root.childNode(withName: "htKKMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgeBandBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKKMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgeBandBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKKMBees(on root: SCNNode) {
        if root.childNode(withName: "htKKMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgeBandBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKMDew(on root: SCNNode) {
        if root.childNode(withName: "htKKMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgeBandBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKKMGrass(on root: SCNNode) {
        if root.childNode(withName: "htKKMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgeBandBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKKMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKKMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgeBandBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKMStone(on root: SCNNode) {
        if root.childNode(withName: "htKKMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgeBandBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKMSoil(on root: SCNNode) {
        if root.childNode(withName: "htKKMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEdgeBandBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKMCloth(on root: SCNNode) {
        if root.childNode(withName: "htKKMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEdgeBandBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKMBase(on root: SCNNode) {
        if root.childNode(withName: "htKKMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEdgeBandBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKMShadow(on root: SCNNode) {
        if root.childNode(withName: "htKKMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEdgeBandBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgeBandBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
