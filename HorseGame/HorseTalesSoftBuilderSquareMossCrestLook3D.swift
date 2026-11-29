import SceneKit
import UIKit

/// Soft HT SoftBuilderSquareMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuilderSquareMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDACBlooms(on: root)
        addDACStems(on: root)
        addDACLeaves(on: root)
        addDACBees(on: root)
        addDACDew(on: root)
        addDACGrass(on: root)
        addDACButterfly(on: root)
        addDACStone(on: root)
        addDACSoil(on: root)
        addDACCloth(on: root)
        addDACBase(on: root)
        addDACShadow(on: root)
        polishSoftBuilderSquareMossCrestMaterials(on: root)
    }

    private static func addDACBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDACBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDACBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuilderSquareMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDACStems(on root: SCNNode) {
        if root.childNode(withName: "htDACStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDACStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuilderSquareMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDACLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDACLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDACLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuilderSquareMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDACBees(on root: SCNNode) {
        if root.childNode(withName: "htDACBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDACBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuilderSquareMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDACDew(on root: SCNNode) {
        if root.childNode(withName: "htDACDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDACDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuilderSquareMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDACGrass(on root: SCNNode) {
        if root.childNode(withName: "htDACGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDACGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuilderSquareMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDACButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDACButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDACButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuilderSquareMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDACStone(on root: SCNNode) {
        if root.childNode(withName: "htDACStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDACStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuilderSquareMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDACSoil(on root: SCNNode) {
        if root.childNode(withName: "htDACSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDACSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBuilderSquareMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDACCloth(on root: SCNNode) {
        if root.childNode(withName: "htDACCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDACCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBuilderSquareMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDACBase(on root: SCNNode) {
        if root.childNode(withName: "htDACBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDACBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBuilderSquareMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDACShadow(on root: SCNNode) {
        if root.childNode(withName: "htDACShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDACShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBuilderSquareMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuilderSquareMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
