import SceneKit
import UIKit

/// Soft HT SoftCaulkGunMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCaulkGunMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDGWBlooms(on: root)
        addDGWStems(on: root)
        addDGWLeaves(on: root)
        addDGWBees(on: root)
        addDGWDew(on: root)
        addDGWGrass(on: root)
        addDGWButterfly(on: root)
        addDGWStone(on: root)
        addDGWSoil(on: root)
        addDGWCloth(on: root)
        addDGWBase(on: root)
        addDGWShadow(on: root)
        polishSoftCaulkGunMossCrestMaterials(on: root)
    }

    private static func addDGWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDGWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGWBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCaulkGunMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGWStems(on root: SCNNode) {
        if root.childNode(withName: "htDGWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGWStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCaulkGunMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDGWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGWLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCaulkGunMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDGWBees(on root: SCNNode) {
        if root.childNode(withName: "htDGWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGWBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCaulkGunMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGWDew(on root: SCNNode) {
        if root.childNode(withName: "htDGWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGWDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCaulkGunMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDGWGrass(on root: SCNNode) {
        if root.childNode(withName: "htDGWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGWGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCaulkGunMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDGWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDGWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGWButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCaulkGunMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGWStone(on root: SCNNode) {
        if root.childNode(withName: "htDGWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGWStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCaulkGunMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGWSoil(on root: SCNNode) {
        if root.childNode(withName: "htDGWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGWSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCaulkGunMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGWCloth(on root: SCNNode) {
        if root.childNode(withName: "htDGWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGWCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCaulkGunMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGWBase(on root: SCNNode) {
        if root.childNode(withName: "htDGWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGWBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCaulkGunMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGWShadow(on root: SCNNode) {
        if root.childNode(withName: "htDGWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGWShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCaulkGunMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCaulkGunMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
