import SceneKit
import UIKit

/// Soft HT SoftJumpGroundLineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpGroundLineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHEQBlooms(on: root)
        addHEQStems(on: root)
        addHEQLeaves(on: root)
        addHEQBees(on: root)
        addHEQDew(on: root)
        addHEQGrass(on: root)
        addHEQButterfly(on: root)
        addHEQStone(on: root)
        addHEQSoil(on: root)
        addHEQCloth(on: root)
        addHEQBase(on: root)
        addHEQShadow(on: root)
        polishSoftJumpGroundLineMossCrestMaterials(on: root)
    }

    private static func addHEQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHEQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpGroundLineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEQStems(on root: SCNNode) {
        if root.childNode(withName: "htHEQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpGroundLineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHEQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpGroundLineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHEQBees(on root: SCNNode) {
        if root.childNode(withName: "htHEQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpGroundLineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEQDew(on root: SCNNode) {
        if root.childNode(withName: "htHEQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpGroundLineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHEQGrass(on root: SCNNode) {
        if root.childNode(withName: "htHEQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpGroundLineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHEQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHEQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpGroundLineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEQStone(on root: SCNNode) {
        if root.childNode(withName: "htHEQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpGroundLineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEQSoil(on root: SCNNode) {
        if root.childNode(withName: "htHEQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJumpGroundLineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEQCloth(on root: SCNNode) {
        if root.childNode(withName: "htHEQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJumpGroundLineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEQBase(on root: SCNNode) {
        if root.childNode(withName: "htHEQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJumpGroundLineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEQShadow(on root: SCNNode) {
        if root.childNode(withName: "htHEQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJumpGroundLineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpGroundLineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
