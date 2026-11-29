import SceneKit
import UIKit

/// Soft HT SoftSquirrelCacheMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSquirrelCacheMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXpjBlooms(on: root)
        addXpjStems(on: root)
        addXpjLeaves(on: root)
        addXpjBees(on: root)
        addXpjDew(on: root)
        addXpjGrass(on: root)
        addXpjButterfly(on: root)
        addXpjStone(on: root)
        addXpjSoil(on: root)
        addXpjCloth(on: root)
        addXpjBase(on: root)
        addXpjShadow(on: root)
        polishSoftSquirrelCacheMossCrestMaterials(on: root)
    }

    private static func addXpjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXpjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpjBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSquirrelCacheMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXpjStems(on root: SCNNode) {
        if root.childNode(withName: "htXpjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpjStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSquirrelCacheMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXpjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXpjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpjLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSquirrelCacheMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXpjBees(on root: SCNNode) {
        if root.childNode(withName: "htXpjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpjBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSquirrelCacheMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXpjDew(on root: SCNNode) {
        if root.childNode(withName: "htXpjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpjDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSquirrelCacheMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXpjGrass(on root: SCNNode) {
        if root.childNode(withName: "htXpjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpjGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSquirrelCacheMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXpjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXpjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpjButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSquirrelCacheMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXpjStone(on root: SCNNode) {
        if root.childNode(withName: "htXpjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpjStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSquirrelCacheMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXpjSoil(on root: SCNNode) {
        if root.childNode(withName: "htXpjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpjSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSquirrelCacheMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXpjCloth(on root: SCNNode) {
        if root.childNode(withName: "htXpjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpjCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSquirrelCacheMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXpjBase(on root: SCNNode) {
        if root.childNode(withName: "htXpjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpjBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSquirrelCacheMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXpjShadow(on root: SCNNode) {
        if root.childNode(withName: "htXpjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXpjShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSquirrelCacheMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSquirrelCacheMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
