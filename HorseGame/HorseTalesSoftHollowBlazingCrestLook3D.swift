import SceneKit
import UIKit

/// Soft HT SoftHollowBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHollowBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHlwBlooms(on: root)
        addHlwStems(on: root)
        addHlwLeaves(on: root)
        addHlwBees(on: root)
        addHlwDew(on: root)
        addHlwGrass(on: root)
        addHlwButterfly(on: root)
        addHlwStone(on: root)
        addHlwSoil(on: root)
        addHlwCloth(on: root)
        addHlwBase(on: root)
        addHlwShadow(on: root)
        polishSoftHollowBlazingCrestMaterials(on: root)
    }

    private static func addHlwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHlwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlwBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHollowBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHlwStems(on root: SCNNode) {
        if root.childNode(withName: "htHlwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlwStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHollowBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHlwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHlwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlwLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHollowBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHlwBees(on root: SCNNode) {
        if root.childNode(withName: "htHlwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlwBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHollowBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHlwDew(on root: SCNNode) {
        if root.childNode(withName: "htHlwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlwDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHollowBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHlwGrass(on root: SCNNode) {
        if root.childNode(withName: "htHlwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlwGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHollowBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHlwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHlwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlwButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHollowBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHlwStone(on root: SCNNode) {
        if root.childNode(withName: "htHlwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlwStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHollowBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHlwSoil(on root: SCNNode) {
        if root.childNode(withName: "htHlwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlwSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHollowBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHlwCloth(on root: SCNNode) {
        if root.childNode(withName: "htHlwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlwCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHollowBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHlwBase(on root: SCNNode) {
        if root.childNode(withName: "htHlwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlwBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHollowBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHlwShadow(on root: SCNNode) {
        if root.childNode(withName: "htHlwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHlwShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHollowBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHollowBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
