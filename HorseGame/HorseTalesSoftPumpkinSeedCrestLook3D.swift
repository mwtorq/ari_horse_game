import SceneKit
import UIKit

/// Soft HT SoftPumpkinSeedCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPumpkinSeedCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPktBlooms(on: root)
        addPktStems(on: root)
        addPktLeaves(on: root)
        addPktBees(on: root)
        addPktDew(on: root)
        addPktGrass(on: root)
        addPktButterfly(on: root)
        addPktStone(on: root)
        addPktSoil(on: root)
        addPktCloth(on: root)
        addPktBase(on: root)
        addPktShadow(on: root)
        polishSoftPumpkinSeedCrestMaterials(on: root)
    }

    private static func addPktBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPktBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPktBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPumpkinSeedCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPktStems(on root: SCNNode) {
        if root.childNode(withName: "htPktStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPktStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPumpkinSeedCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPktLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPktLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPktLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPumpkinSeedCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPktBees(on root: SCNNode) {
        if root.childNode(withName: "htPktBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPktBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPumpkinSeedCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPktDew(on root: SCNNode) {
        if root.childNode(withName: "htPktDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPktDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPumpkinSeedCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPktGrass(on root: SCNNode) {
        if root.childNode(withName: "htPktGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPktGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPumpkinSeedCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPktButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPktButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPktButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPumpkinSeedCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPktStone(on root: SCNNode) {
        if root.childNode(withName: "htPktStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPktStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPumpkinSeedCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPktSoil(on root: SCNNode) {
        if root.childNode(withName: "htPktSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPktSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPumpkinSeedCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPktCloth(on root: SCNNode) {
        if root.childNode(withName: "htPktCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPktCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPumpkinSeedCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPktBase(on root: SCNNode) {
        if root.childNode(withName: "htPktBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPktBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPumpkinSeedCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPktShadow(on root: SCNNode) {
        if root.childNode(withName: "htPktShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPktShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPumpkinSeedCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPumpkinSeedCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
