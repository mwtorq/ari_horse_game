import SceneKit
import UIKit

/// Soft HT SoftFennelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFennelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWfiBlooms(on: root)
        addWfiStems(on: root)
        addWfiLeaves(on: root)
        addWfiBees(on: root)
        addWfiDew(on: root)
        addWfiGrass(on: root)
        addWfiButterfly(on: root)
        addWfiStone(on: root)
        addWfiSoil(on: root)
        addWfiCloth(on: root)
        addWfiBase(on: root)
        addWfiShadow(on: root)
        polishSoftFennelMossCrestMaterials(on: root)
    }

    private static func addWfiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWfiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfiBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFennelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWfiStems(on root: SCNNode) {
        if root.childNode(withName: "htWfiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfiStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFennelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWfiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWfiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfiLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFennelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWfiBees(on root: SCNNode) {
        if root.childNode(withName: "htWfiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfiBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFennelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWfiDew(on root: SCNNode) {
        if root.childNode(withName: "htWfiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfiDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFennelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWfiGrass(on root: SCNNode) {
        if root.childNode(withName: "htWfiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfiGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFennelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWfiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWfiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfiButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFennelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWfiStone(on root: SCNNode) {
        if root.childNode(withName: "htWfiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfiStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFennelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWfiSoil(on root: SCNNode) {
        if root.childNode(withName: "htWfiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfiSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFennelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWfiCloth(on root: SCNNode) {
        if root.childNode(withName: "htWfiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfiCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFennelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWfiBase(on root: SCNNode) {
        if root.childNode(withName: "htWfiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfiBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFennelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWfiShadow(on root: SCNNode) {
        if root.childNode(withName: "htWfiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWfiShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFennelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFennelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
