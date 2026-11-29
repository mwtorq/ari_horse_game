import SceneKit
import UIKit

/// Soft HT SoftShoeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShoeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addStkBlooms(on: root)
        addStkStems(on: root)
        addStkLeaves(on: root)
        addStkBees(on: root)
        addStkDew(on: root)
        addStkGrass(on: root)
        addStkButterfly(on: root)
        addStkStone(on: root)
        addStkSoil(on: root)
        addStkCloth(on: root)
        addStkBase(on: root)
        addStkShadow(on: root)
        polishSoftShoeMossCrestMaterials(on: root)
    }

    private static func addStkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htStkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStkBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShoeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStkStems(on root: SCNNode) {
        if root.childNode(withName: "htStkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStkStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShoeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addStkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htStkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStkLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShoeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addStkBees(on root: SCNNode) {
        if root.childNode(withName: "htStkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStkBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShoeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStkDew(on root: SCNNode) {
        if root.childNode(withName: "htStkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStkDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShoeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addStkGrass(on root: SCNNode) {
        if root.childNode(withName: "htStkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStkGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShoeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addStkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htStkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStkButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShoeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStkStone(on root: SCNNode) {
        if root.childNode(withName: "htStkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStkStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShoeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addStkSoil(on root: SCNNode) {
        if root.childNode(withName: "htStkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStkSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShoeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStkCloth(on root: SCNNode) {
        if root.childNode(withName: "htStkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStkCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShoeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStkBase(on root: SCNNode) {
        if root.childNode(withName: "htStkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStkBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShoeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStkShadow(on root: SCNNode) {
        if root.childNode(withName: "htStkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStkShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShoeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShoeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
