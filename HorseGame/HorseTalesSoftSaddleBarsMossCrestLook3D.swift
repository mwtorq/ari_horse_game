import SceneKit
import UIKit

/// Soft HT SoftSaddleBarsMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleBarsMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHPNBlooms(on: root)
        addHPNStems(on: root)
        addHPNLeaves(on: root)
        addHPNBees(on: root)
        addHPNDew(on: root)
        addHPNGrass(on: root)
        addHPNButterfly(on: root)
        addHPNStone(on: root)
        addHPNSoil(on: root)
        addHPNCloth(on: root)
        addHPNBase(on: root)
        addHPNShadow(on: root)
        polishSoftSaddleBarsMossCrestMaterials(on: root)
    }

    private static func addHPNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHPNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPNBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleBarsMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPNStems(on root: SCNNode) {
        if root.childNode(withName: "htHPNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPNStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleBarsMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHPNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPNLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleBarsMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHPNBees(on root: SCNNode) {
        if root.childNode(withName: "htHPNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPNBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleBarsMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPNDew(on root: SCNNode) {
        if root.childNode(withName: "htHPNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPNDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleBarsMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHPNGrass(on root: SCNNode) {
        if root.childNode(withName: "htHPNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPNGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleBarsMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHPNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHPNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPNButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleBarsMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPNStone(on root: SCNNode) {
        if root.childNode(withName: "htHPNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPNStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleBarsMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPNSoil(on root: SCNNode) {
        if root.childNode(withName: "htHPNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPNSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSaddleBarsMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPNCloth(on root: SCNNode) {
        if root.childNode(withName: "htHPNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPNCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSaddleBarsMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPNBase(on root: SCNNode) {
        if root.childNode(withName: "htHPNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPNBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSaddleBarsMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPNShadow(on root: SCNNode) {
        if root.childNode(withName: "htHPNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPNShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSaddleBarsMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleBarsMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
