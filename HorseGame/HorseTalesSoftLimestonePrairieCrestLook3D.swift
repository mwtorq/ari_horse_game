import SceneKit
import UIKit

/// Soft HT SoftLimestonePrairieCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLimestonePrairieCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLmxBlooms(on: root)
        addLmxStems(on: root)
        addLmxLeaves(on: root)
        addLmxBees(on: root)
        addLmxDew(on: root)
        addLmxGrass(on: root)
        addLmxButterfly(on: root)
        addLmxStone(on: root)
        addLmxSoil(on: root)
        addLmxCloth(on: root)
        addLmxBase(on: root)
        addLmxShadow(on: root)
        polishSoftLimestonePrairieCrestMaterials(on: root)
    }

    private static func addLmxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLmxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmxBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLimestonePrairieCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLmxStems(on root: SCNNode) {
        if root.childNode(withName: "htLmxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmxStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLimestonePrairieCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLmxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLmxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmxLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLimestonePrairieCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLmxBees(on root: SCNNode) {
        if root.childNode(withName: "htLmxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmxBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLimestonePrairieCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLmxDew(on root: SCNNode) {
        if root.childNode(withName: "htLmxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmxDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLimestonePrairieCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLmxGrass(on root: SCNNode) {
        if root.childNode(withName: "htLmxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmxGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLimestonePrairieCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLmxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLmxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmxButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLimestonePrairieCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLmxStone(on root: SCNNode) {
        if root.childNode(withName: "htLmxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmxStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLimestonePrairieCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLmxSoil(on root: SCNNode) {
        if root.childNode(withName: "htLmxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmxSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLimestonePrairieCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLmxCloth(on root: SCNNode) {
        if root.childNode(withName: "htLmxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmxCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLimestonePrairieCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLmxBase(on root: SCNNode) {
        if root.childNode(withName: "htLmxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmxBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLimestonePrairieCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLmxShadow(on root: SCNNode) {
        if root.childNode(withName: "htLmxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmxShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLimestonePrairieCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLimestonePrairieCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
