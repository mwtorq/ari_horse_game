import SceneKit
import UIKit

/// Soft HT SoftMetalBladeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMetalBladeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDJYBlooms(on: root)
        addDJYStems(on: root)
        addDJYLeaves(on: root)
        addDJYBees(on: root)
        addDJYDew(on: root)
        addDJYGrass(on: root)
        addDJYButterfly(on: root)
        addDJYStone(on: root)
        addDJYSoil(on: root)
        addDJYCloth(on: root)
        addDJYBase(on: root)
        addDJYShadow(on: root)
        polishSoftMetalBladeMossCrestMaterials(on: root)
    }

    private static func addDJYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDJYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJYBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMetalBladeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJYStems(on root: SCNNode) {
        if root.childNode(withName: "htDJYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJYStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMetalBladeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDJYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJYLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMetalBladeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDJYBees(on root: SCNNode) {
        if root.childNode(withName: "htDJYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJYBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMetalBladeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJYDew(on root: SCNNode) {
        if root.childNode(withName: "htDJYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJYDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMetalBladeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDJYGrass(on root: SCNNode) {
        if root.childNode(withName: "htDJYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJYGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMetalBladeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDJYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDJYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJYButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMetalBladeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJYStone(on root: SCNNode) {
        if root.childNode(withName: "htDJYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJYStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMetalBladeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJYSoil(on root: SCNNode) {
        if root.childNode(withName: "htDJYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJYSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMetalBladeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJYCloth(on root: SCNNode) {
        if root.childNode(withName: "htDJYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJYCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMetalBladeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJYBase(on root: SCNNode) {
        if root.childNode(withName: "htDJYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJYBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMetalBladeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJYShadow(on root: SCNNode) {
        if root.childNode(withName: "htDJYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJYShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMetalBladeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMetalBladeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
