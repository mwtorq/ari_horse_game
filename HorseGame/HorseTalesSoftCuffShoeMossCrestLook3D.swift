import SceneKit
import UIKit

/// Soft HT SoftCuffShoeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCuffShoeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCGDBlooms(on: root)
        addCGDStems(on: root)
        addCGDLeaves(on: root)
        addCGDBees(on: root)
        addCGDDew(on: root)
        addCGDGrass(on: root)
        addCGDButterfly(on: root)
        addCGDStone(on: root)
        addCGDSoil(on: root)
        addCGDCloth(on: root)
        addCGDBase(on: root)
        addCGDShadow(on: root)
        polishSoftCuffShoeMossCrestMaterials(on: root)
    }

    private static func addCGDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCGDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGDBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCuffShoeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGDStems(on root: SCNNode) {
        if root.childNode(withName: "htCGDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGDStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCuffShoeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCGDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGDLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCuffShoeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCGDBees(on root: SCNNode) {
        if root.childNode(withName: "htCGDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGDBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCuffShoeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGDDew(on root: SCNNode) {
        if root.childNode(withName: "htCGDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGDDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCuffShoeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCGDGrass(on root: SCNNode) {
        if root.childNode(withName: "htCGDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGDGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCuffShoeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCGDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCGDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGDButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCuffShoeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGDStone(on root: SCNNode) {
        if root.childNode(withName: "htCGDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGDStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCuffShoeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGDSoil(on root: SCNNode) {
        if root.childNode(withName: "htCGDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGDSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCuffShoeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGDCloth(on root: SCNNode) {
        if root.childNode(withName: "htCGDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGDCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCuffShoeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGDBase(on root: SCNNode) {
        if root.childNode(withName: "htCGDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGDBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCuffShoeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGDShadow(on root: SCNNode) {
        if root.childNode(withName: "htCGDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGDShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCuffShoeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCuffShoeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
