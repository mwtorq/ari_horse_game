import SceneKit
import UIKit

/// Soft HT SoftPumpkinSpiceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPumpkinSpiceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPpjBlooms(on: root)
        addPpjStems(on: root)
        addPpjLeaves(on: root)
        addPpjBees(on: root)
        addPpjDew(on: root)
        addPpjGrass(on: root)
        addPpjButterfly(on: root)
        addPpjStone(on: root)
        addPpjSoil(on: root)
        addPpjCloth(on: root)
        addPpjBase(on: root)
        addPpjShadow(on: root)
        polishSoftPumpkinSpiceMossCrestMaterials(on: root)
    }

    private static func addPpjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPpjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpjBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPumpkinSpiceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpjStems(on root: SCNNode) {
        if root.childNode(withName: "htPpjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpjStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPumpkinSpiceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPpjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPpjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpjLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPumpkinSpiceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPpjBees(on root: SCNNode) {
        if root.childNode(withName: "htPpjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpjBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPumpkinSpiceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpjDew(on root: SCNNode) {
        if root.childNode(withName: "htPpjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpjDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPumpkinSpiceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPpjGrass(on root: SCNNode) {
        if root.childNode(withName: "htPpjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpjGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPumpkinSpiceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPpjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPpjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpjButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPumpkinSpiceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpjStone(on root: SCNNode) {
        if root.childNode(withName: "htPpjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpjStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPumpkinSpiceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPpjSoil(on root: SCNNode) {
        if root.childNode(withName: "htPpjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpjSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPumpkinSpiceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpjCloth(on root: SCNNode) {
        if root.childNode(withName: "htPpjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpjCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPumpkinSpiceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpjBase(on root: SCNNode) {
        if root.childNode(withName: "htPpjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpjBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPumpkinSpiceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpjShadow(on root: SCNNode) {
        if root.childNode(withName: "htPpjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpjShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPumpkinSpiceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPumpkinSpiceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
