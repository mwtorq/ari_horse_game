import SceneKit
import UIKit

/// Soft HT SoftHitchPinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHitchPinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCQBBlooms(on: root)
        addCQBStems(on: root)
        addCQBLeaves(on: root)
        addCQBBees(on: root)
        addCQBDew(on: root)
        addCQBGrass(on: root)
        addCQBButterfly(on: root)
        addCQBStone(on: root)
        addCQBSoil(on: root)
        addCQBCloth(on: root)
        addCQBBase(on: root)
        addCQBShadow(on: root)
        polishSoftHitchPinMossCrestMaterials(on: root)
    }

    private static func addCQBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCQBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQBBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHitchPinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQBStems(on root: SCNNode) {
        if root.childNode(withName: "htCQBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQBStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHitchPinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCQBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQBLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHitchPinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCQBBees(on root: SCNNode) {
        if root.childNode(withName: "htCQBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQBBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHitchPinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQBDew(on root: SCNNode) {
        if root.childNode(withName: "htCQBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQBDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHitchPinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCQBGrass(on root: SCNNode) {
        if root.childNode(withName: "htCQBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQBGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHitchPinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCQBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCQBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQBButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHitchPinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQBStone(on root: SCNNode) {
        if root.childNode(withName: "htCQBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQBStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHitchPinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQBSoil(on root: SCNNode) {
        if root.childNode(withName: "htCQBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQBSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHitchPinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQBCloth(on root: SCNNode) {
        if root.childNode(withName: "htCQBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQBCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHitchPinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQBBase(on root: SCNNode) {
        if root.childNode(withName: "htCQBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQBBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHitchPinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQBShadow(on root: SCNNode) {
        if root.childNode(withName: "htCQBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQBShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHitchPinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHitchPinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
