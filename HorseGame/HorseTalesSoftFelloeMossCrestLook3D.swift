import SceneKit
import UIKit

/// Soft HT SoftFelloeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFelloeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVdwBlooms(on: root)
        addVdwStems(on: root)
        addVdwLeaves(on: root)
        addVdwBees(on: root)
        addVdwDew(on: root)
        addVdwGrass(on: root)
        addVdwButterfly(on: root)
        addVdwStone(on: root)
        addVdwSoil(on: root)
        addVdwCloth(on: root)
        addVdwBase(on: root)
        addVdwShadow(on: root)
        polishSoftFelloeMossCrestMaterials(on: root)
    }

    private static func addVdwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVdwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVdwBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFelloeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVdwStems(on root: SCNNode) {
        if root.childNode(withName: "htVdwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVdwStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFelloeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVdwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVdwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVdwLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFelloeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVdwBees(on root: SCNNode) {
        if root.childNode(withName: "htVdwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVdwBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFelloeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVdwDew(on root: SCNNode) {
        if root.childNode(withName: "htVdwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVdwDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFelloeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVdwGrass(on root: SCNNode) {
        if root.childNode(withName: "htVdwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVdwGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFelloeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVdwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVdwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVdwButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFelloeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVdwStone(on root: SCNNode) {
        if root.childNode(withName: "htVdwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVdwStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFelloeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVdwSoil(on root: SCNNode) {
        if root.childNode(withName: "htVdwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVdwSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFelloeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVdwCloth(on root: SCNNode) {
        if root.childNode(withName: "htVdwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVdwCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFelloeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVdwBase(on root: SCNNode) {
        if root.childNode(withName: "htVdwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVdwBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFelloeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVdwShadow(on root: SCNNode) {
        if root.childNode(withName: "htVdwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVdwShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFelloeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFelloeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
