import SceneKit
import UIKit

/// Soft HT SoftCrowBarLongMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrowBarLongMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDLBBlooms(on: root)
        addDLBStems(on: root)
        addDLBLeaves(on: root)
        addDLBBees(on: root)
        addDLBDew(on: root)
        addDLBGrass(on: root)
        addDLBButterfly(on: root)
        addDLBStone(on: root)
        addDLBSoil(on: root)
        addDLBCloth(on: root)
        addDLBBase(on: root)
        addDLBShadow(on: root)
        polishSoftCrowBarLongMossCrestMaterials(on: root)
    }

    private static func addDLBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDLBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrowBarLongMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLBStems(on root: SCNNode) {
        if root.childNode(withName: "htDLBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrowBarLongMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDLBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrowBarLongMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDLBBees(on root: SCNNode) {
        if root.childNode(withName: "htDLBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrowBarLongMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLBDew(on root: SCNNode) {
        if root.childNode(withName: "htDLBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrowBarLongMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDLBGrass(on root: SCNNode) {
        if root.childNode(withName: "htDLBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrowBarLongMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDLBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDLBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrowBarLongMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLBStone(on root: SCNNode) {
        if root.childNode(withName: "htDLBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrowBarLongMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLBSoil(on root: SCNNode) {
        if root.childNode(withName: "htDLBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrowBarLongMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLBCloth(on root: SCNNode) {
        if root.childNode(withName: "htDLBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrowBarLongMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLBBase(on root: SCNNode) {
        if root.childNode(withName: "htDLBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrowBarLongMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLBShadow(on root: SCNNode) {
        if root.childNode(withName: "htDLBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrowBarLongMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrowBarLongMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
