import SceneKit
import UIKit

/// Soft HT CulversRoot accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCulversRootLook3D {

    static func applyAll(on root: SCNNode) {
        addCvrBlooms(on: root)
        addCvrStems(on: root)
        addCvrLeaves(on: root)
        addCvrBees(on: root)
        addCvrDew(on: root)
        addCvrGrass(on: root)
        addCvrButterfly(on: root)
        addCvrStone(on: root)
        addCvrSoil(on: root)
        addCvrCloth(on: root)
        addCvrBase(on: root)
        addCvrShadow(on: root)
        polishCulversRootMaterials(on: root)
    }

    private static func addCvrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCvrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvrBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.culversRootBloom(index: i)
            b.position = SCNVector3(p.x + 0.45 + Float(i % 4) * 0.12, 0.28, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCvrStems(on root: SCNNode) {
        if root.childNode(withName: "htCvrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvrStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.culversRootStem(index: i)
            st.position = SCNVector3(p.x + 0.45 + Float(i % 4) * 0.12, 0.14, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCvrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCvrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvrLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.culversRootLeaf(index: i)
            l.position = SCNVector3(p.x + 0.4 + Float(i) * 0.12, 0.31, p.z + 0.35)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCvrBees(on root: SCNNode) {
        if root.childNode(withName: "htCvrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvrBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.culversRootBee(index: i)
            b.position = SCNVector3(p.x + 0.55 + Float(i) * 0.12, 0.38, p.z + 0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCvrDew(on root: SCNNode) {
        if root.childNode(withName: "htCvrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvrDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.culversRootDew(index: i)
            d.position = SCNVector3(p.x + 0.5 + Float(i) * 0.08, 0.15, p.z + 0.45)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCvrGrass(on root: SCNNode) {
        if root.childNode(withName: "htCvrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvrGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.culversRootGrass(index: i)
            g.position = SCNVector3(p.x + 0.35 + Float(i) * 0.1, 0.3, p.z + 0.3)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCvrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCvrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvrButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.culversRootButterfly(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i) * 0.2, 0.44, p.z + 0.55)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCvrStone(on root: SCNNode) {
        if root.childNode(withName: "htCvrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvrStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.culversRootStone(index: i)
            st.position = SCNVector3(p.x + 0.3 + Float(i) * 0.18, 0.05, p.z + 0.55)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCvrSoil(on root: SCNNode) {
        if root.childNode(withName: "htCvrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvrSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.culversRootSoil()
        so.position = SCNVector3(p.x + 0.6, 0.03, p.z + 0.45)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addCvrCloth(on root: SCNNode) {
        if root.childNode(withName: "htCvrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvrCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.culversRootCloth()
        c.position = SCNVector3(p.x + 0.6, 0.04, p.z + 0.45)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addCvrBase(on root: SCNNode) {
        if root.childNode(withName: "htCvrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvrBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.culversRootBase()
        b.position = SCNVector3(p.x + 0.6, 0.01, p.z + 0.45)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addCvrShadow(on root: SCNNode) {
        if root.childNode(withName: "htCvrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvrShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.culversRootShadow()
        sh.position = SCNVector3(p.x + 0.6, 0.005, p.z + 0.45)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishCulversRootMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
