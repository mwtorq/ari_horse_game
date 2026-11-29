import SceneKit
import UIKit

/// Soft HT Mistflower accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesMistflowerLook3D {

    static func applyAll(on root: SCNNode) {
        addMsfBlooms(on: root)
        addMsfStems(on: root)
        addMsfLeaves(on: root)
        addMsfBees(on: root)
        addMsfDew(on: root)
        addMsfGrass(on: root)
        addMsfButterfly(on: root)
        addMsfStone(on: root)
        addMsfSoil(on: root)
        addMsfCloth(on: root)
        addMsfBase(on: root)
        addMsfShadow(on: root)
        polishMistflowerMaterials(on: root)
    }

    private static func addMsfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMsfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsfBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.mistflowerBloom(index: i)
            b.position = SCNVector3(p.x + 0.45 + Float(i % 4) * 0.12, 0.16, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMsfStems(on root: SCNNode) {
        if root.childNode(withName: "htMsfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsfStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.mistflowerStem(index: i)
            st.position = SCNVector3(p.x + 0.45 + Float(i % 4) * 0.12, 0.08, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMsfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMsfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsfLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.mistflowerLeaf(index: i)
            l.position = SCNVector3(p.x + 0.4 + Float(i) * 0.12, 0.19, p.z + 0.35)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMsfBees(on root: SCNNode) {
        if root.childNode(withName: "htMsfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsfBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.mistflowerBee(index: i)
            b.position = SCNVector3(p.x + 0.55 + Float(i) * 0.12, 0.26, p.z + 0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMsfDew(on root: SCNNode) {
        if root.childNode(withName: "htMsfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsfDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.mistflowerDew(index: i)
            d.position = SCNVector3(p.x + 0.5 + Float(i) * 0.08, 0.09, p.z + 0.45)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMsfGrass(on root: SCNNode) {
        if root.childNode(withName: "htMsfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsfGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.mistflowerGrass(index: i)
            g.position = SCNVector3(p.x + 0.35 + Float(i) * 0.1, 0.18, p.z + 0.3)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMsfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMsfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsfButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.mistflowerButterfly(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i) * 0.2, 0.32, p.z + 0.55)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMsfStone(on root: SCNNode) {
        if root.childNode(withName: "htMsfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsfStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.mistflowerStone(index: i)
            st.position = SCNVector3(p.x + 0.3 + Float(i) * 0.18, 0.05, p.z + 0.55)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMsfSoil(on root: SCNNode) {
        if root.childNode(withName: "htMsfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsfSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.mistflowerSoil()
        so.position = SCNVector3(p.x + 0.6, 0.03, p.z + 0.45)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addMsfCloth(on root: SCNNode) {
        if root.childNode(withName: "htMsfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsfCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.mistflowerCloth()
        c.position = SCNVector3(p.x + 0.6, 0.04, p.z + 0.45)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addMsfBase(on root: SCNNode) {
        if root.childNode(withName: "htMsfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsfBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.mistflowerBase()
        b.position = SCNVector3(p.x + 0.6, 0.01, p.z + 0.45)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addMsfShadow(on root: SCNNode) {
        if root.childNode(withName: "htMsfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsfShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.mistflowerShadow()
        sh.position = SCNVector3(p.x + 0.6, 0.005, p.z + 0.45)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishMistflowerMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
