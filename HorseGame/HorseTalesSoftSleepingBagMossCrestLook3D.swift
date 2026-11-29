import SceneKit
import UIKit

/// Soft HT SoftSleepingBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSleepingBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLqjBlooms(on: root)
        addLqjStems(on: root)
        addLqjLeaves(on: root)
        addLqjBees(on: root)
        addLqjDew(on: root)
        addLqjGrass(on: root)
        addLqjButterfly(on: root)
        addLqjStone(on: root)
        addLqjSoil(on: root)
        addLqjCloth(on: root)
        addLqjBase(on: root)
        addLqjShadow(on: root)
        polishSoftSleepingBagMossCrestMaterials(on: root)
    }

    private static func addLqjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLqjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqjBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSleepingBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLqjStems(on root: SCNNode) {
        if root.childNode(withName: "htLqjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqjStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSleepingBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLqjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLqjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqjLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSleepingBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLqjBees(on root: SCNNode) {
        if root.childNode(withName: "htLqjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqjBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSleepingBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLqjDew(on root: SCNNode) {
        if root.childNode(withName: "htLqjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqjDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSleepingBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLqjGrass(on root: SCNNode) {
        if root.childNode(withName: "htLqjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqjGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSleepingBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLqjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLqjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqjButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSleepingBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLqjStone(on root: SCNNode) {
        if root.childNode(withName: "htLqjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqjStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSleepingBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLqjSoil(on root: SCNNode) {
        if root.childNode(withName: "htLqjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqjSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSleepingBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLqjCloth(on root: SCNNode) {
        if root.childNode(withName: "htLqjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqjCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSleepingBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLqjBase(on root: SCNNode) {
        if root.childNode(withName: "htLqjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqjBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSleepingBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLqjShadow(on root: SCNNode) {
        if root.childNode(withName: "htLqjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLqjShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSleepingBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSleepingBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
