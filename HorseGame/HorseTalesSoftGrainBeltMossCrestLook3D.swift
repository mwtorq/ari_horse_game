import SceneKit
import UIKit

/// Soft HT SoftGrainBeltMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainBeltMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGUZBlooms(on: root)
        addGUZStems(on: root)
        addGUZLeaves(on: root)
        addGUZBees(on: root)
        addGUZDew(on: root)
        addGUZGrass(on: root)
        addGUZButterfly(on: root)
        addGUZStone(on: root)
        addGUZSoil(on: root)
        addGUZCloth(on: root)
        addGUZBase(on: root)
        addGUZShadow(on: root)
        polishSoftGrainBeltMossCrestMaterials(on: root)
    }

    private static func addGUZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGUZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainBeltMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUZStems(on root: SCNNode) {
        if root.childNode(withName: "htGUZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainBeltMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGUZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainBeltMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGUZBees(on root: SCNNode) {
        if root.childNode(withName: "htGUZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainBeltMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUZDew(on root: SCNNode) {
        if root.childNode(withName: "htGUZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainBeltMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGUZGrass(on root: SCNNode) {
        if root.childNode(withName: "htGUZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainBeltMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGUZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGUZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainBeltMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUZStone(on root: SCNNode) {
        if root.childNode(withName: "htGUZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainBeltMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUZSoil(on root: SCNNode) {
        if root.childNode(withName: "htGUZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGrainBeltMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUZCloth(on root: SCNNode) {
        if root.childNode(withName: "htGUZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGrainBeltMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUZBase(on root: SCNNode) {
        if root.childNode(withName: "htGUZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGrainBeltMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUZShadow(on root: SCNNode) {
        if root.childNode(withName: "htGUZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGrainBeltMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainBeltMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
