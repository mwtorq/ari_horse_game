import SceneKit
import UIKit

/// Soft HT SoftHummingFeederMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHummingFeederMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZaeBlooms(on: root)
        addZaeStems(on: root)
        addZaeLeaves(on: root)
        addZaeBees(on: root)
        addZaeDew(on: root)
        addZaeGrass(on: root)
        addZaeButterfly(on: root)
        addZaeStone(on: root)
        addZaeSoil(on: root)
        addZaeCloth(on: root)
        addZaeBase(on: root)
        addZaeShadow(on: root)
        polishSoftHummingFeederMossCrestMaterials(on: root)
    }

    private static func addZaeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZaeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaeBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softHummingFeederMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZaeStems(on root: SCNNode) {
        if root.childNode(withName: "htZaeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaeStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softHummingFeederMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZaeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZaeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaeLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softHummingFeederMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZaeBees(on root: SCNNode) {
        if root.childNode(withName: "htZaeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaeBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softHummingFeederMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZaeDew(on root: SCNNode) {
        if root.childNode(withName: "htZaeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaeDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softHummingFeederMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZaeGrass(on root: SCNNode) {
        if root.childNode(withName: "htZaeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaeGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softHummingFeederMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZaeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZaeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaeButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softHummingFeederMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZaeStone(on root: SCNNode) {
        if root.childNode(withName: "htZaeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaeStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softHummingFeederMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZaeSoil(on root: SCNNode) {
        if root.childNode(withName: "htZaeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaeSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHummingFeederMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZaeCloth(on root: SCNNode) {
        if root.childNode(withName: "htZaeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaeCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHummingFeederMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZaeBase(on root: SCNNode) {
        if root.childNode(withName: "htZaeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaeBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHummingFeederMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZaeShadow(on root: SCNNode) {
        if root.childNode(withName: "htZaeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZaeShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHummingFeederMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHummingFeederMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
