import SceneKit
import UIKit

/// Soft HT SoftSpokesMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpokesMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUdwBlooms(on: root)
        addUdwStems(on: root)
        addUdwLeaves(on: root)
        addUdwBees(on: root)
        addUdwDew(on: root)
        addUdwGrass(on: root)
        addUdwButterfly(on: root)
        addUdwStone(on: root)
        addUdwSoil(on: root)
        addUdwCloth(on: root)
        addUdwBase(on: root)
        addUdwShadow(on: root)
        polishSoftSpokesMossCrestMaterials(on: root)
    }

    private static func addUdwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUdwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUdwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpokesMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUdwStems(on root: SCNNode) {
        if root.childNode(withName: "htUdwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUdwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpokesMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUdwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUdwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUdwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpokesMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUdwBees(on root: SCNNode) {
        if root.childNode(withName: "htUdwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUdwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpokesMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUdwDew(on root: SCNNode) {
        if root.childNode(withName: "htUdwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUdwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpokesMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUdwGrass(on root: SCNNode) {
        if root.childNode(withName: "htUdwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUdwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpokesMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUdwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUdwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUdwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpokesMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUdwStone(on root: SCNNode) {
        if root.childNode(withName: "htUdwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUdwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpokesMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUdwSoil(on root: SCNNode) {
        if root.childNode(withName: "htUdwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUdwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpokesMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUdwCloth(on root: SCNNode) {
        if root.childNode(withName: "htUdwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUdwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpokesMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUdwBase(on root: SCNNode) {
        if root.childNode(withName: "htUdwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUdwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpokesMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUdwShadow(on root: SCNNode) {
        if root.childNode(withName: "htUdwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUdwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpokesMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpokesMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
