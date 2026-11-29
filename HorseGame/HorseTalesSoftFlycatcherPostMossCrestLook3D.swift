import SceneKit
import UIKit

/// Soft HT SoftFlycatcherPostMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlycatcherPostMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBKZBlooms(on: root)
        addBKZStems(on: root)
        addBKZLeaves(on: root)
        addBKZBees(on: root)
        addBKZDew(on: root)
        addBKZGrass(on: root)
        addBKZButterfly(on: root)
        addBKZStone(on: root)
        addBKZSoil(on: root)
        addBKZCloth(on: root)
        addBKZBase(on: root)
        addBKZShadow(on: root)
        polishSoftFlycatcherPostMossCrestMaterials(on: root)
    }

    private static func addBKZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBKZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlycatcherPostMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKZStems(on root: SCNNode) {
        if root.childNode(withName: "htBKZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlycatcherPostMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBKZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlycatcherPostMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBKZBees(on root: SCNNode) {
        if root.childNode(withName: "htBKZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlycatcherPostMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKZDew(on root: SCNNode) {
        if root.childNode(withName: "htBKZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlycatcherPostMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBKZGrass(on root: SCNNode) {
        if root.childNode(withName: "htBKZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlycatcherPostMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBKZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBKZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlycatcherPostMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKZStone(on root: SCNNode) {
        if root.childNode(withName: "htBKZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlycatcherPostMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKZSoil(on root: SCNNode) {
        if root.childNode(withName: "htBKZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlycatcherPostMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKZCloth(on root: SCNNode) {
        if root.childNode(withName: "htBKZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlycatcherPostMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKZBase(on root: SCNNode) {
        if root.childNode(withName: "htBKZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlycatcherPostMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKZShadow(on root: SCNNode) {
        if root.childNode(withName: "htBKZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlycatcherPostMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlycatcherPostMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
