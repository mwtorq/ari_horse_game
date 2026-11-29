import SceneKit
import UIKit

/// Soft HT SoftWaterTroughBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterTroughBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFQBBlooms(on: root)
        addFQBStems(on: root)
        addFQBLeaves(on: root)
        addFQBBees(on: root)
        addFQBDew(on: root)
        addFQBGrass(on: root)
        addFQBButterfly(on: root)
        addFQBStone(on: root)
        addFQBSoil(on: root)
        addFQBCloth(on: root)
        addFQBBase(on: root)
        addFQBShadow(on: root)
        polishSoftWaterTroughBarnMossCrestMaterials(on: root)
    }

    private static func addFQBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFQBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterTroughBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQBStems(on root: SCNNode) {
        if root.childNode(withName: "htFQBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterTroughBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFQBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterTroughBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFQBBees(on root: SCNNode) {
        if root.childNode(withName: "htFQBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterTroughBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQBDew(on root: SCNNode) {
        if root.childNode(withName: "htFQBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterTroughBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFQBGrass(on root: SCNNode) {
        if root.childNode(withName: "htFQBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterTroughBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFQBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFQBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterTroughBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQBStone(on root: SCNNode) {
        if root.childNode(withName: "htFQBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterTroughBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQBSoil(on root: SCNNode) {
        if root.childNode(withName: "htFQBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWaterTroughBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQBCloth(on root: SCNNode) {
        if root.childNode(withName: "htFQBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWaterTroughBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQBBase(on root: SCNNode) {
        if root.childNode(withName: "htFQBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWaterTroughBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQBShadow(on root: SCNNode) {
        if root.childNode(withName: "htFQBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWaterTroughBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterTroughBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
