import SceneKit
import UIKit

/// Soft HT SoftItalianLongCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftItalianLongCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addItlBlooms(on: root)
        addItlStems(on: root)
        addItlLeaves(on: root)
        addItlBees(on: root)
        addItlDew(on: root)
        addItlGrass(on: root)
        addItlButterfly(on: root)
        addItlStone(on: root)
        addItlSoil(on: root)
        addItlCloth(on: root)
        addItlBase(on: root)
        addItlShadow(on: root)
        polishSoftItalianLongCrestMaterials(on: root)
    }

    private static func addItlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htItlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItlBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softItalianLongCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addItlStems(on root: SCNNode) {
        if root.childNode(withName: "htItlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItlStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softItalianLongCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addItlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htItlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItlLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softItalianLongCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addItlBees(on root: SCNNode) {
        if root.childNode(withName: "htItlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItlBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softItalianLongCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addItlDew(on root: SCNNode) {
        if root.childNode(withName: "htItlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItlDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softItalianLongCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addItlGrass(on root: SCNNode) {
        if root.childNode(withName: "htItlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItlGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softItalianLongCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addItlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htItlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItlButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softItalianLongCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addItlStone(on root: SCNNode) {
        if root.childNode(withName: "htItlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItlStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softItalianLongCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addItlSoil(on root: SCNNode) {
        if root.childNode(withName: "htItlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItlSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softItalianLongCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addItlCloth(on root: SCNNode) {
        if root.childNode(withName: "htItlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItlCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softItalianLongCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addItlBase(on root: SCNNode) {
        if root.childNode(withName: "htItlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItlBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softItalianLongCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addItlShadow(on root: SCNNode) {
        if root.childNode(withName: "htItlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htItlShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softItalianLongCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftItalianLongCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
