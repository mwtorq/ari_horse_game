import SceneKit
import UIKit

/// Soft HT BlackEyedSusan accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBlackEyedSusanLook3D {

    static func applyAll(on root: SCNNode) {
        addBesBlooms(on: root)
        addBesStems(on: root)
        addBesLeaves(on: root)
        addBesBees(on: root)
        addBesDew(on: root)
        addBesGrass(on: root)
        addBesButterfly(on: root)
        addBesStone(on: root)
        addBesSoil(on: root)
        addBesCloth(on: root)
        addBesBase(on: root)
        addBesShadow(on: root)
        polishBlackEyedSusanMaterials(on: root)
    }

    private static func addBesBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBesBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBesBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.blackEyedSusanBloom(index: i)
            b.position = SCNVector3(p.x + 0.55 + Float(i % 4) * 0.12, 0.18, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBesStems(on root: SCNNode) {
        if root.childNode(withName: "htBesStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBesStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.blackEyedSusanStem(index: i)
            st.position = SCNVector3(p.x + 0.55 + Float(i % 4) * 0.12, 0.09, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBesLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBesLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBesLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.blackEyedSusanLeaf(index: i)
            l.position = SCNVector3(p.x + 0.5 + Float(i) * 0.12, 0.21, p.z + 0.35000000000000003)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBesBees(on root: SCNNode) {
        if root.childNode(withName: "htBesBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBesBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.blackEyedSusanBee(index: i)
            b.position = SCNVector3(p.x + 0.65 + Float(i) * 0.12, 0.28, p.z + 0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBesDew(on root: SCNNode) {
        if root.childNode(withName: "htBesDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBesDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.blackEyedSusanDew(index: i)
            d.position = SCNVector3(p.x + 0.6000000000000001 + Float(i) * 0.08, 0.1, p.z + 0.45)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBesGrass(on root: SCNNode) {
        if root.childNode(withName: "htBesGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBesGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.blackEyedSusanGrass(index: i)
            g.position = SCNVector3(p.x + 0.45000000000000007 + Float(i) * 0.1, 0.19999999999999998, p.z + 0.30000000000000004)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBesButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBesButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBesButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.blackEyedSusanButterfly(index: i)
            b.position = SCNVector3(p.x + 0.7000000000000001 + Float(i) * 0.2, 0.34, p.z + 0.55)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBesStone(on root: SCNNode) {
        if root.childNode(withName: "htBesStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBesStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.blackEyedSusanStone(index: i)
            st.position = SCNVector3(p.x + 0.4 + Float(i) * 0.18, 0.05, p.z + 0.55)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBesSoil(on root: SCNNode) {
        if root.childNode(withName: "htBesSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBesSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.blackEyedSusanSoil()
        so.position = SCNVector3(p.x + 0.7000000000000001, 0.03, p.z + 0.45)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addBesCloth(on root: SCNNode) {
        if root.childNode(withName: "htBesCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBesCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.blackEyedSusanCloth()
        c.position = SCNVector3(p.x + 0.7000000000000001, 0.04, p.z + 0.45)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addBesBase(on root: SCNNode) {
        if root.childNode(withName: "htBesBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBesBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.blackEyedSusanBase()
        b.position = SCNVector3(p.x + 0.7000000000000001, 0.01, p.z + 0.45)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addBesShadow(on root: SCNNode) {
        if root.childNode(withName: "htBesShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBesShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.blackEyedSusanShadow()
        sh.position = SCNVector3(p.x + 0.7000000000000001, 0.005, p.z + 0.45)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishBlackEyedSusanMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
