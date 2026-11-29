import SceneKit
import UIKit

/// Soft HT SoftCouplerSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCouplerSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCRWBlooms(on: root)
        addCRWStems(on: root)
        addCRWLeaves(on: root)
        addCRWBees(on: root)
        addCRWDew(on: root)
        addCRWGrass(on: root)
        addCRWButterfly(on: root)
        addCRWStone(on: root)
        addCRWSoil(on: root)
        addCRWCloth(on: root)
        addCRWBase(on: root)
        addCRWShadow(on: root)
        polishSoftCouplerSetMossCrestMaterials(on: root)
    }

    private static func addCRWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCRWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCouplerSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRWStems(on root: SCNNode) {
        if root.childNode(withName: "htCRWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCouplerSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCRWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCouplerSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCRWBees(on root: SCNNode) {
        if root.childNode(withName: "htCRWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCouplerSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRWDew(on root: SCNNode) {
        if root.childNode(withName: "htCRWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCouplerSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCRWGrass(on root: SCNNode) {
        if root.childNode(withName: "htCRWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCouplerSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCRWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCRWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCouplerSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRWStone(on root: SCNNode) {
        if root.childNode(withName: "htCRWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCouplerSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRWSoil(on root: SCNNode) {
        if root.childNode(withName: "htCRWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCouplerSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRWCloth(on root: SCNNode) {
        if root.childNode(withName: "htCRWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCouplerSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRWBase(on root: SCNNode) {
        if root.childNode(withName: "htCRWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCouplerSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRWShadow(on root: SCNNode) {
        if root.childNode(withName: "htCRWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCouplerSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCouplerSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
