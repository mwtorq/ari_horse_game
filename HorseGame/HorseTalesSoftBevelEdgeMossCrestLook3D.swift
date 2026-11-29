import SceneKit
import UIKit

/// Soft HT SoftBevelEdgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBevelEdgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDCBBlooms(on: root)
        addDCBStems(on: root)
        addDCBLeaves(on: root)
        addDCBBees(on: root)
        addDCBDew(on: root)
        addDCBGrass(on: root)
        addDCBButterfly(on: root)
        addDCBStone(on: root)
        addDCBSoil(on: root)
        addDCBCloth(on: root)
        addDCBBase(on: root)
        addDCBShadow(on: root)
        polishSoftBevelEdgeMossCrestMaterials(on: root)
    }

    private static func addDCBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDCBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCBBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBevelEdgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCBStems(on root: SCNNode) {
        if root.childNode(withName: "htDCBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCBStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBevelEdgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDCBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCBLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBevelEdgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDCBBees(on root: SCNNode) {
        if root.childNode(withName: "htDCBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCBBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBevelEdgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCBDew(on root: SCNNode) {
        if root.childNode(withName: "htDCBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCBDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBevelEdgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDCBGrass(on root: SCNNode) {
        if root.childNode(withName: "htDCBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCBGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBevelEdgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDCBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDCBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCBButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBevelEdgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCBStone(on root: SCNNode) {
        if root.childNode(withName: "htDCBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCBStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBevelEdgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCBSoil(on root: SCNNode) {
        if root.childNode(withName: "htDCBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCBSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBevelEdgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCBCloth(on root: SCNNode) {
        if root.childNode(withName: "htDCBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCBCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBevelEdgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCBBase(on root: SCNNode) {
        if root.childNode(withName: "htDCBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCBBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBevelEdgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCBShadow(on root: SCNNode) {
        if root.childNode(withName: "htDCBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCBShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBevelEdgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBevelEdgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
