import SceneKit
import UIKit

/// Soft HT SoftLockingPliersMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLockingPliersMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCWWBlooms(on: root)
        addCWWStems(on: root)
        addCWWLeaves(on: root)
        addCWWBees(on: root)
        addCWWDew(on: root)
        addCWWGrass(on: root)
        addCWWButterfly(on: root)
        addCWWStone(on: root)
        addCWWSoil(on: root)
        addCWWCloth(on: root)
        addCWWBase(on: root)
        addCWWShadow(on: root)
        polishSoftLockingPliersMossCrestMaterials(on: root)
    }

    private static func addCWWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCWWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softLockingPliersMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWWStems(on root: SCNNode) {
        if root.childNode(withName: "htCWWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softLockingPliersMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCWWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softLockingPliersMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCWWBees(on root: SCNNode) {
        if root.childNode(withName: "htCWWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softLockingPliersMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWWDew(on root: SCNNode) {
        if root.childNode(withName: "htCWWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softLockingPliersMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCWWGrass(on root: SCNNode) {
        if root.childNode(withName: "htCWWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softLockingPliersMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCWWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCWWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softLockingPliersMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWWStone(on root: SCNNode) {
        if root.childNode(withName: "htCWWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softLockingPliersMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWWSoil(on root: SCNNode) {
        if root.childNode(withName: "htCWWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLockingPliersMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWWCloth(on root: SCNNode) {
        if root.childNode(withName: "htCWWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLockingPliersMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWWBase(on root: SCNNode) {
        if root.childNode(withName: "htCWWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLockingPliersMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWWShadow(on root: SCNNode) {
        if root.childNode(withName: "htCWWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLockingPliersMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLockingPliersMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
