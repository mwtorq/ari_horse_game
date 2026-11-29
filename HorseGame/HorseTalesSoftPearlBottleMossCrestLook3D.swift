import SceneKit
import UIKit

/// Soft HT SoftPearlBottleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPearlBottleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEPZBlooms(on: root)
        addEPZStems(on: root)
        addEPZLeaves(on: root)
        addEPZBees(on: root)
        addEPZDew(on: root)
        addEPZGrass(on: root)
        addEPZButterfly(on: root)
        addEPZStone(on: root)
        addEPZSoil(on: root)
        addEPZCloth(on: root)
        addEPZBase(on: root)
        addEPZShadow(on: root)
        polishSoftPearlBottleMossCrestMaterials(on: root)
    }

    private static func addEPZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEPZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPearlBottleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPZStems(on root: SCNNode) {
        if root.childNode(withName: "htEPZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPearlBottleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEPZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPearlBottleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEPZBees(on root: SCNNode) {
        if root.childNode(withName: "htEPZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPearlBottleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPZDew(on root: SCNNode) {
        if root.childNode(withName: "htEPZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPearlBottleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEPZGrass(on root: SCNNode) {
        if root.childNode(withName: "htEPZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPearlBottleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEPZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEPZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPearlBottleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPZStone(on root: SCNNode) {
        if root.childNode(withName: "htEPZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPearlBottleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPZSoil(on root: SCNNode) {
        if root.childNode(withName: "htEPZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPearlBottleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPZCloth(on root: SCNNode) {
        if root.childNode(withName: "htEPZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPearlBottleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPZBase(on root: SCNNode) {
        if root.childNode(withName: "htEPZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPearlBottleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPZShadow(on root: SCNNode) {
        if root.childNode(withName: "htEPZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPearlBottleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPearlBottleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
