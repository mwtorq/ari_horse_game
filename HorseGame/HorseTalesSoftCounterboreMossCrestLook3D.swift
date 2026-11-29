import SceneKit
import UIKit

/// Soft HT SoftCounterboreMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCounterboreMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDEBBlooms(on: root)
        addDEBStems(on: root)
        addDEBLeaves(on: root)
        addDEBBees(on: root)
        addDEBDew(on: root)
        addDEBGrass(on: root)
        addDEBButterfly(on: root)
        addDEBStone(on: root)
        addDEBSoil(on: root)
        addDEBCloth(on: root)
        addDEBBase(on: root)
        addDEBShadow(on: root)
        polishSoftCounterboreMossCrestMaterials(on: root)
    }

    private static func addDEBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDEBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEBBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCounterboreMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEBStems(on root: SCNNode) {
        if root.childNode(withName: "htDEBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEBStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCounterboreMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDEBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEBLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCounterboreMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDEBBees(on root: SCNNode) {
        if root.childNode(withName: "htDEBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEBBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCounterboreMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEBDew(on root: SCNNode) {
        if root.childNode(withName: "htDEBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEBDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCounterboreMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDEBGrass(on root: SCNNode) {
        if root.childNode(withName: "htDEBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEBGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCounterboreMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDEBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDEBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEBButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCounterboreMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEBStone(on root: SCNNode) {
        if root.childNode(withName: "htDEBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEBStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCounterboreMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEBSoil(on root: SCNNode) {
        if root.childNode(withName: "htDEBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEBSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCounterboreMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEBCloth(on root: SCNNode) {
        if root.childNode(withName: "htDEBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEBCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCounterboreMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEBBase(on root: SCNNode) {
        if root.childNode(withName: "htDEBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEBBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCounterboreMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEBShadow(on root: SCNNode) {
        if root.childNode(withName: "htDEBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEBShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCounterboreMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCounterboreMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
