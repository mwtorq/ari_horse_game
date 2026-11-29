import SceneKit
import UIKit

/// Soft HT SoftJunglefowlPenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJunglefowlPenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBNMBlooms(on: root)
        addBNMStems(on: root)
        addBNMLeaves(on: root)
        addBNMBees(on: root)
        addBNMDew(on: root)
        addBNMGrass(on: root)
        addBNMButterfly(on: root)
        addBNMStone(on: root)
        addBNMSoil(on: root)
        addBNMCloth(on: root)
        addBNMBase(on: root)
        addBNMShadow(on: root)
        polishSoftJunglefowlPenMossCrestMaterials(on: root)
    }

    private static func addBNMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBNMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softJunglefowlPenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNMStems(on root: SCNNode) {
        if root.childNode(withName: "htBNMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softJunglefowlPenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBNMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softJunglefowlPenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBNMBees(on root: SCNNode) {
        if root.childNode(withName: "htBNMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softJunglefowlPenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNMDew(on root: SCNNode) {
        if root.childNode(withName: "htBNMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softJunglefowlPenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBNMGrass(on root: SCNNode) {
        if root.childNode(withName: "htBNMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softJunglefowlPenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBNMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBNMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softJunglefowlPenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNMStone(on root: SCNNode) {
        if root.childNode(withName: "htBNMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softJunglefowlPenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNMSoil(on root: SCNNode) {
        if root.childNode(withName: "htBNMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJunglefowlPenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNMCloth(on root: SCNNode) {
        if root.childNode(withName: "htBNMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJunglefowlPenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNMBase(on root: SCNNode) {
        if root.childNode(withName: "htBNMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJunglefowlPenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNMShadow(on root: SCNNode) {
        if root.childNode(withName: "htBNMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJunglefowlPenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJunglefowlPenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
