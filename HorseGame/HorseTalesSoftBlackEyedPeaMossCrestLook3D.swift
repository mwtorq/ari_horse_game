import SceneKit
import UIKit

/// Soft HT SoftBlackEyedPeaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlackEyedPeaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addABQBlooms(on: root)
        addABQStems(on: root)
        addABQLeaves(on: root)
        addABQBees(on: root)
        addABQDew(on: root)
        addABQGrass(on: root)
        addABQButterfly(on: root)
        addABQStone(on: root)
        addABQSoil(on: root)
        addABQCloth(on: root)
        addABQBase(on: root)
        addABQShadow(on: root)
        polishSoftBlackEyedPeaMossCrestMaterials(on: root)
    }

    private static func addABQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htABQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlackEyedPeaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABQStems(on root: SCNNode) {
        if root.childNode(withName: "htABQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlackEyedPeaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htABQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlackEyedPeaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addABQBees(on root: SCNNode) {
        if root.childNode(withName: "htABQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlackEyedPeaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABQDew(on root: SCNNode) {
        if root.childNode(withName: "htABQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlackEyedPeaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addABQGrass(on root: SCNNode) {
        if root.childNode(withName: "htABQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlackEyedPeaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addABQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htABQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlackEyedPeaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABQStone(on root: SCNNode) {
        if root.childNode(withName: "htABQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlackEyedPeaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABQSoil(on root: SCNNode) {
        if root.childNode(withName: "htABQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlackEyedPeaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABQCloth(on root: SCNNode) {
        if root.childNode(withName: "htABQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlackEyedPeaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABQBase(on root: SCNNode) {
        if root.childNode(withName: "htABQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlackEyedPeaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABQShadow(on root: SCNNode) {
        if root.childNode(withName: "htABQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlackEyedPeaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlackEyedPeaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
