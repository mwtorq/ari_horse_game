import SceneKit
import UIKit

/// Soft HT SoftSwitchgrassCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSwitchgrassCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSwjBlooms(on: root)
        addSwjStems(on: root)
        addSwjLeaves(on: root)
        addSwjBees(on: root)
        addSwjDew(on: root)
        addSwjGrass(on: root)
        addSwjButterfly(on: root)
        addSwjStone(on: root)
        addSwjSoil(on: root)
        addSwjCloth(on: root)
        addSwjBase(on: root)
        addSwjShadow(on: root)
        polishSoftSwitchgrassCrestMaterials(on: root)
    }

    private static func addSwjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSwjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwjBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSwitchgrassCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwjStems(on root: SCNNode) {
        if root.childNode(withName: "htSwjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwjStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSwitchgrassCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSwjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwjLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSwitchgrassCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSwjBees(on root: SCNNode) {
        if root.childNode(withName: "htSwjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwjBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSwitchgrassCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwjDew(on root: SCNNode) {
        if root.childNode(withName: "htSwjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwjDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSwitchgrassCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSwjGrass(on root: SCNNode) {
        if root.childNode(withName: "htSwjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwjGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSwitchgrassCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSwjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSwjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwjButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSwitchgrassCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwjStone(on root: SCNNode) {
        if root.childNode(withName: "htSwjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwjStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSwitchgrassCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwjSoil(on root: SCNNode) {
        if root.childNode(withName: "htSwjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwjSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSwitchgrassCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwjCloth(on root: SCNNode) {
        if root.childNode(withName: "htSwjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwjCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSwitchgrassCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwjBase(on root: SCNNode) {
        if root.childNode(withName: "htSwjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwjBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSwitchgrassCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwjShadow(on root: SCNNode) {
        if root.childNode(withName: "htSwjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwjShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSwitchgrassCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSwitchgrassCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
