import SceneKit
import UIKit

/// Soft HT SoftSplittingAxeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSplittingAxeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDKRBlooms(on: root)
        addDKRStems(on: root)
        addDKRLeaves(on: root)
        addDKRBees(on: root)
        addDKRDew(on: root)
        addDKRGrass(on: root)
        addDKRButterfly(on: root)
        addDKRStone(on: root)
        addDKRSoil(on: root)
        addDKRCloth(on: root)
        addDKRBase(on: root)
        addDKRShadow(on: root)
        polishSoftSplittingAxeMossCrestMaterials(on: root)
    }

    private static func addDKRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDKRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKRBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSplittingAxeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKRStems(on root: SCNNode) {
        if root.childNode(withName: "htDKRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKRStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSplittingAxeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDKRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKRLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSplittingAxeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDKRBees(on root: SCNNode) {
        if root.childNode(withName: "htDKRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKRBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSplittingAxeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKRDew(on root: SCNNode) {
        if root.childNode(withName: "htDKRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKRDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSplittingAxeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDKRGrass(on root: SCNNode) {
        if root.childNode(withName: "htDKRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKRGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSplittingAxeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDKRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDKRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKRButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSplittingAxeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKRStone(on root: SCNNode) {
        if root.childNode(withName: "htDKRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKRStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSplittingAxeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKRSoil(on root: SCNNode) {
        if root.childNode(withName: "htDKRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKRSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSplittingAxeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKRCloth(on root: SCNNode) {
        if root.childNode(withName: "htDKRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKRCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSplittingAxeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKRBase(on root: SCNNode) {
        if root.childNode(withName: "htDKRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKRBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSplittingAxeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKRShadow(on root: SCNNode) {
        if root.childNode(withName: "htDKRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKRShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSplittingAxeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSplittingAxeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
