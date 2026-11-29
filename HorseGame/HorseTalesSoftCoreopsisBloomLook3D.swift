import SceneKit
import UIKit

/// Soft HT SoftCoreopsisBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoreopsisBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addCqbBlooms(on: root)
        addCqbStems(on: root)
        addCqbLeaves(on: root)
        addCqbBees(on: root)
        addCqbDew(on: root)
        addCqbGrass(on: root)
        addCqbButterfly(on: root)
        addCqbStone(on: root)
        addCqbSoil(on: root)
        addCqbCloth(on: root)
        addCqbBase(on: root)
        addCqbShadow(on: root)
        polishSoftCoreopsisBloomMaterials(on: root)
    }

    private static func addCqbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCqbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoreopsisBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.54 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCqbStems(on root: SCNNode) {
        if root.childNode(withName: "htCqbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoreopsisBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.54 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCqbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCqbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoreopsisBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.49)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCqbBees(on root: SCNNode) {
        if root.childNode(withName: "htCqbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoreopsisBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.64)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCqbDew(on root: SCNNode) {
        if root.childNode(withName: "htCqbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoreopsisBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.59)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCqbGrass(on root: SCNNode) {
        if root.childNode(withName: "htCqbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoreopsisBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.44)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCqbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCqbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoreopsisBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.69)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCqbStone(on root: SCNNode) {
        if root.childNode(withName: "htCqbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoreopsisBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.69)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCqbSoil(on root: SCNNode) {
        if root.childNode(withName: "htCqbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoreopsisBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCqbCloth(on root: SCNNode) {
        if root.childNode(withName: "htCqbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoreopsisBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCqbBase(on root: SCNNode) {
        if root.childNode(withName: "htCqbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoreopsisBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCqbShadow(on root: SCNNode) {
        if root.childNode(withName: "htCqbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCqbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoreopsisBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoreopsisBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
