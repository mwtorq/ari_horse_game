import SceneKit
import UIKit

/// Soft HT SoftYarrowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftYarrowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKteBlooms(on: root)
        addKteStems(on: root)
        addKteLeaves(on: root)
        addKteBees(on: root)
        addKteDew(on: root)
        addKteGrass(on: root)
        addKteButterfly(on: root)
        addKteStone(on: root)
        addKteSoil(on: root)
        addKteCloth(on: root)
        addKteBase(on: root)
        addKteShadow(on: root)
        polishSoftYarrowMossCrestMaterials(on: root)
    }

    private static func addKteBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKteBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKteBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softYarrowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKteStems(on root: SCNNode) {
        if root.childNode(withName: "htKteStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKteStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softYarrowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKteLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKteLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKteLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softYarrowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKteBees(on root: SCNNode) {
        if root.childNode(withName: "htKteBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKteBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softYarrowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKteDew(on root: SCNNode) {
        if root.childNode(withName: "htKteDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKteDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softYarrowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKteGrass(on root: SCNNode) {
        if root.childNode(withName: "htKteGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKteGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softYarrowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKteButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKteButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKteButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softYarrowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKteStone(on root: SCNNode) {
        if root.childNode(withName: "htKteStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKteStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softYarrowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKteSoil(on root: SCNNode) {
        if root.childNode(withName: "htKteSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKteSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softYarrowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKteCloth(on root: SCNNode) {
        if root.childNode(withName: "htKteCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKteCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softYarrowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKteBase(on root: SCNNode) {
        if root.childNode(withName: "htKteBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKteBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softYarrowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKteShadow(on root: SCNNode) {
        if root.childNode(withName: "htKteShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKteShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softYarrowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftYarrowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
