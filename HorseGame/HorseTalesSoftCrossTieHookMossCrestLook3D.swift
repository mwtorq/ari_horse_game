import SceneKit
import UIKit

/// Soft HT SoftCrossTieHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTieHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHCWBlooms(on: root)
        addHCWStems(on: root)
        addHCWLeaves(on: root)
        addHCWBees(on: root)
        addHCWDew(on: root)
        addHCWGrass(on: root)
        addHCWButterfly(on: root)
        addHCWStone(on: root)
        addHCWSoil(on: root)
        addHCWCloth(on: root)
        addHCWBase(on: root)
        addHCWShadow(on: root)
        polishSoftCrossTieHookMossCrestMaterials(on: root)
    }

    private static func addHCWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHCWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTieHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCWStems(on root: SCNNode) {
        if root.childNode(withName: "htHCWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTieHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHCWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTieHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHCWBees(on root: SCNNode) {
        if root.childNode(withName: "htHCWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTieHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCWDew(on root: SCNNode) {
        if root.childNode(withName: "htHCWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTieHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHCWGrass(on root: SCNNode) {
        if root.childNode(withName: "htHCWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTieHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHCWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHCWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTieHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCWStone(on root: SCNNode) {
        if root.childNode(withName: "htHCWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTieHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCWSoil(on root: SCNNode) {
        if root.childNode(withName: "htHCWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrossTieHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCWCloth(on root: SCNNode) {
        if root.childNode(withName: "htHCWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrossTieHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCWBase(on root: SCNNode) {
        if root.childNode(withName: "htHCWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrossTieHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCWShadow(on root: SCNNode) {
        if root.childNode(withName: "htHCWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCrossTieHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTieHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
