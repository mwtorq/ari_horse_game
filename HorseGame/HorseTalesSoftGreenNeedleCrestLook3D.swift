import SceneKit
import UIKit

/// Soft HT SoftGreenNeedleCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGreenNeedleCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYppBlooms(on: root)
        addYppStems(on: root)
        addYppLeaves(on: root)
        addYppBees(on: root)
        addYppDew(on: root)
        addYppGrass(on: root)
        addYppButterfly(on: root)
        addYppStone(on: root)
        addYppSoil(on: root)
        addYppCloth(on: root)
        addYppBase(on: root)
        addYppShadow(on: root)
        polishSoftGreenNeedleCrestMaterials(on: root)
    }

    private static func addYppBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYppBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYppBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGreenNeedleCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYppStems(on root: SCNNode) {
        if root.childNode(withName: "htYppStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYppStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGreenNeedleCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYppLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYppLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYppLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGreenNeedleCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYppBees(on root: SCNNode) {
        if root.childNode(withName: "htYppBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYppBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGreenNeedleCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYppDew(on root: SCNNode) {
        if root.childNode(withName: "htYppDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYppDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGreenNeedleCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYppGrass(on root: SCNNode) {
        if root.childNode(withName: "htYppGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYppGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGreenNeedleCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYppButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYppButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYppButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGreenNeedleCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYppStone(on root: SCNNode) {
        if root.childNode(withName: "htYppStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYppStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGreenNeedleCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYppSoil(on root: SCNNode) {
        if root.childNode(withName: "htYppSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYppSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGreenNeedleCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYppCloth(on root: SCNNode) {
        if root.childNode(withName: "htYppCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYppCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGreenNeedleCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYppBase(on root: SCNNode) {
        if root.childNode(withName: "htYppBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYppBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGreenNeedleCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYppShadow(on root: SCNNode) {
        if root.childNode(withName: "htYppShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYppShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGreenNeedleCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGreenNeedleCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
