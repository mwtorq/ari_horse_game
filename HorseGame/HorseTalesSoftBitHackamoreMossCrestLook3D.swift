import SceneKit
import UIKit

/// Soft HT SoftBitHackamoreMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitHackamoreMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHYZBlooms(on: root)
        addHYZStems(on: root)
        addHYZLeaves(on: root)
        addHYZBees(on: root)
        addHYZDew(on: root)
        addHYZGrass(on: root)
        addHYZButterfly(on: root)
        addHYZStone(on: root)
        addHYZSoil(on: root)
        addHYZCloth(on: root)
        addHYZBase(on: root)
        addHYZShadow(on: root)
        polishSoftBitHackamoreMossCrestMaterials(on: root)
    }

    private static func addHYZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHYZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitHackamoreMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYZStems(on root: SCNNode) {
        if root.childNode(withName: "htHYZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitHackamoreMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHYZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitHackamoreMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHYZBees(on root: SCNNode) {
        if root.childNode(withName: "htHYZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitHackamoreMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYZDew(on root: SCNNode) {
        if root.childNode(withName: "htHYZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitHackamoreMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHYZGrass(on root: SCNNode) {
        if root.childNode(withName: "htHYZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitHackamoreMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHYZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHYZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitHackamoreMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYZStone(on root: SCNNode) {
        if root.childNode(withName: "htHYZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitHackamoreMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYZSoil(on root: SCNNode) {
        if root.childNode(withName: "htHYZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBitHackamoreMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYZCloth(on root: SCNNode) {
        if root.childNode(withName: "htHYZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBitHackamoreMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYZBase(on root: SCNNode) {
        if root.childNode(withName: "htHYZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBitHackamoreMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYZShadow(on root: SCNNode) {
        if root.childNode(withName: "htHYZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBitHackamoreMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitHackamoreMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
