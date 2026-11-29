import SceneKit
import UIKit

/// Soft HT SoftFlyTrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlyTrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBFZBlooms(on: root)
        addBFZStems(on: root)
        addBFZLeaves(on: root)
        addBFZBees(on: root)
        addBFZDew(on: root)
        addBFZGrass(on: root)
        addBFZButterfly(on: root)
        addBFZStone(on: root)
        addBFZSoil(on: root)
        addBFZCloth(on: root)
        addBFZBase(on: root)
        addBFZShadow(on: root)
        polishSoftFlyTrapMossCrestMaterials(on: root)
    }

    private static func addBFZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBFZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlyTrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFZStems(on root: SCNNode) {
        if root.childNode(withName: "htBFZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlyTrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBFZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlyTrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBFZBees(on root: SCNNode) {
        if root.childNode(withName: "htBFZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlyTrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFZDew(on root: SCNNode) {
        if root.childNode(withName: "htBFZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlyTrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBFZGrass(on root: SCNNode) {
        if root.childNode(withName: "htBFZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlyTrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBFZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBFZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlyTrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFZStone(on root: SCNNode) {
        if root.childNode(withName: "htBFZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlyTrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFZSoil(on root: SCNNode) {
        if root.childNode(withName: "htBFZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlyTrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFZCloth(on root: SCNNode) {
        if root.childNode(withName: "htBFZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlyTrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFZBase(on root: SCNNode) {
        if root.childNode(withName: "htBFZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlyTrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFZShadow(on root: SCNNode) {
        if root.childNode(withName: "htBFZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlyTrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlyTrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
