import SceneKit
import UIKit

/// Soft HT SoftHalterHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalterHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHRWBlooms(on: root)
        addHRWStems(on: root)
        addHRWLeaves(on: root)
        addHRWBees(on: root)
        addHRWDew(on: root)
        addHRWGrass(on: root)
        addHRWButterfly(on: root)
        addHRWStone(on: root)
        addHRWSoil(on: root)
        addHRWCloth(on: root)
        addHRWBase(on: root)
        addHRWShadow(on: root)
        polishSoftHalterHookMossCrestMaterials(on: root)
    }

    private static func addHRWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHRWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalterHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRWStems(on root: SCNNode) {
        if root.childNode(withName: "htHRWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalterHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHRWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalterHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHRWBees(on root: SCNNode) {
        if root.childNode(withName: "htHRWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalterHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRWDew(on root: SCNNode) {
        if root.childNode(withName: "htHRWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalterHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHRWGrass(on root: SCNNode) {
        if root.childNode(withName: "htHRWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalterHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHRWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHRWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalterHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRWStone(on root: SCNNode) {
        if root.childNode(withName: "htHRWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalterHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRWSoil(on root: SCNNode) {
        if root.childNode(withName: "htHRWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHalterHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRWCloth(on root: SCNNode) {
        if root.childNode(withName: "htHRWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHalterHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRWBase(on root: SCNNode) {
        if root.childNode(withName: "htHRWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHalterHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRWShadow(on root: SCNNode) {
        if root.childNode(withName: "htHRWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHalterHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalterHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
