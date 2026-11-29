import SceneKit
import UIKit

/// Soft HT SoftVaricellariaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVaricellariaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYgwBlooms(on: root)
        addYgwStems(on: root)
        addYgwLeaves(on: root)
        addYgwBees(on: root)
        addYgwDew(on: root)
        addYgwGrass(on: root)
        addYgwButterfly(on: root)
        addYgwStone(on: root)
        addYgwSoil(on: root)
        addYgwCloth(on: root)
        addYgwBase(on: root)
        addYgwShadow(on: root)
        polishSoftVaricellariaCrestMaterials(on: root)
    }

    private static func addYgwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYgwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYgwBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softVaricellariaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYgwStems(on root: SCNNode) {
        if root.childNode(withName: "htYgwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYgwStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softVaricellariaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYgwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYgwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYgwLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softVaricellariaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYgwBees(on root: SCNNode) {
        if root.childNode(withName: "htYgwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYgwBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softVaricellariaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYgwDew(on root: SCNNode) {
        if root.childNode(withName: "htYgwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYgwDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softVaricellariaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYgwGrass(on root: SCNNode) {
        if root.childNode(withName: "htYgwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYgwGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softVaricellariaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYgwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYgwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYgwButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softVaricellariaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYgwStone(on root: SCNNode) {
        if root.childNode(withName: "htYgwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYgwStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softVaricellariaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYgwSoil(on root: SCNNode) {
        if root.childNode(withName: "htYgwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYgwSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVaricellariaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYgwCloth(on root: SCNNode) {
        if root.childNode(withName: "htYgwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYgwCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVaricellariaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYgwBase(on root: SCNNode) {
        if root.childNode(withName: "htYgwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYgwBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVaricellariaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYgwShadow(on root: SCNNode) {
        if root.childNode(withName: "htYgwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYgwShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVaricellariaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVaricellariaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
