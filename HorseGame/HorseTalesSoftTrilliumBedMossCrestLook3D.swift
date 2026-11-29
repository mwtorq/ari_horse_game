import SceneKit
import UIKit

/// Soft HT SoftTrilliumBedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrilliumBedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSbkBlooms(on: root)
        addSbkStems(on: root)
        addSbkLeaves(on: root)
        addSbkBees(on: root)
        addSbkDew(on: root)
        addSbkGrass(on: root)
        addSbkButterfly(on: root)
        addSbkStone(on: root)
        addSbkSoil(on: root)
        addSbkCloth(on: root)
        addSbkBase(on: root)
        addSbkShadow(on: root)
        polishSoftTrilliumBedMossCrestMaterials(on: root)
    }

    private static func addSbkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSbkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbkBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrilliumBedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbkStems(on root: SCNNode) {
        if root.childNode(withName: "htSbkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbkStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrilliumBedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSbkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSbkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbkLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrilliumBedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSbkBees(on root: SCNNode) {
        if root.childNode(withName: "htSbkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbkBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrilliumBedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbkDew(on root: SCNNode) {
        if root.childNode(withName: "htSbkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbkDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrilliumBedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSbkGrass(on root: SCNNode) {
        if root.childNode(withName: "htSbkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbkGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrilliumBedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSbkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSbkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbkButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrilliumBedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbkStone(on root: SCNNode) {
        if root.childNode(withName: "htSbkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbkStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrilliumBedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSbkSoil(on root: SCNNode) {
        if root.childNode(withName: "htSbkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbkSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrilliumBedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbkCloth(on root: SCNNode) {
        if root.childNode(withName: "htSbkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbkCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrilliumBedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbkBase(on root: SCNNode) {
        if root.childNode(withName: "htSbkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbkBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrilliumBedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbkShadow(on root: SCNNode) {
        if root.childNode(withName: "htSbkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbkShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrilliumBedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrilliumBedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
