import SceneKit
import UIKit

/// Soft HT SoftCloveCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCloveCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addClwBlooms(on: root)
        addClwStems(on: root)
        addClwLeaves(on: root)
        addClwBees(on: root)
        addClwDew(on: root)
        addClwGrass(on: root)
        addClwButterfly(on: root)
        addClwStone(on: root)
        addClwSoil(on: root)
        addClwCloth(on: root)
        addClwBase(on: root)
        addClwShadow(on: root)
        polishSoftCloveCrestMaterials(on: root)
    }

    private static func addClwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htClwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClwBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCloveCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClwStems(on root: SCNNode) {
        if root.childNode(withName: "htClwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClwStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCloveCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addClwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htClwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClwLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCloveCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addClwBees(on root: SCNNode) {
        if root.childNode(withName: "htClwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClwBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCloveCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClwDew(on root: SCNNode) {
        if root.childNode(withName: "htClwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClwDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCloveCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addClwGrass(on root: SCNNode) {
        if root.childNode(withName: "htClwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClwGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCloveCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addClwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htClwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClwButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCloveCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClwStone(on root: SCNNode) {
        if root.childNode(withName: "htClwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClwStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCloveCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addClwSoil(on root: SCNNode) {
        if root.childNode(withName: "htClwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClwSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCloveCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClwCloth(on root: SCNNode) {
        if root.childNode(withName: "htClwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClwCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCloveCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClwBase(on root: SCNNode) {
        if root.childNode(withName: "htClwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClwBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCloveCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClwShadow(on root: SCNNode) {
        if root.childNode(withName: "htClwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClwShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCloveCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCloveCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
