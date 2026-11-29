import SceneKit
import UIKit

/// Soft HT SoftCaneStandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCaneStandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDZQBlooms(on: root)
        addDZQStems(on: root)
        addDZQLeaves(on: root)
        addDZQBees(on: root)
        addDZQDew(on: root)
        addDZQGrass(on: root)
        addDZQButterfly(on: root)
        addDZQStone(on: root)
        addDZQSoil(on: root)
        addDZQCloth(on: root)
        addDZQBase(on: root)
        addDZQShadow(on: root)
        polishSoftCaneStandMossCrestMaterials(on: root)
    }

    private static func addDZQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDZQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCaneStandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZQStems(on root: SCNNode) {
        if root.childNode(withName: "htDZQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCaneStandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDZQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCaneStandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDZQBees(on root: SCNNode) {
        if root.childNode(withName: "htDZQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCaneStandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZQDew(on root: SCNNode) {
        if root.childNode(withName: "htDZQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCaneStandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDZQGrass(on root: SCNNode) {
        if root.childNode(withName: "htDZQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCaneStandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDZQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDZQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCaneStandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZQStone(on root: SCNNode) {
        if root.childNode(withName: "htDZQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCaneStandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZQSoil(on root: SCNNode) {
        if root.childNode(withName: "htDZQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCaneStandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZQCloth(on root: SCNNode) {
        if root.childNode(withName: "htDZQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCaneStandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZQBase(on root: SCNNode) {
        if root.childNode(withName: "htDZQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCaneStandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZQShadow(on root: SCNNode) {
        if root.childNode(withName: "htDZQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCaneStandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCaneStandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
