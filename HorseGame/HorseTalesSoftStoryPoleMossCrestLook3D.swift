import SceneKit
import UIKit

/// Soft HT SoftStoryPoleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStoryPoleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDADBlooms(on: root)
        addDADStems(on: root)
        addDADLeaves(on: root)
        addDADBees(on: root)
        addDADDew(on: root)
        addDADGrass(on: root)
        addDADButterfly(on: root)
        addDADStone(on: root)
        addDADSoil(on: root)
        addDADCloth(on: root)
        addDADBase(on: root)
        addDADShadow(on: root)
        polishSoftStoryPoleMossCrestMaterials(on: root)
    }

    private static func addDADBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDADBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDADBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softStoryPoleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDADStems(on root: SCNNode) {
        if root.childNode(withName: "htDADStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDADStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softStoryPoleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDADLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDADLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDADLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softStoryPoleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDADBees(on root: SCNNode) {
        if root.childNode(withName: "htDADBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDADBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softStoryPoleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDADDew(on root: SCNNode) {
        if root.childNode(withName: "htDADDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDADDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softStoryPoleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDADGrass(on root: SCNNode) {
        if root.childNode(withName: "htDADGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDADGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softStoryPoleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDADButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDADButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDADButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softStoryPoleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDADStone(on root: SCNNode) {
        if root.childNode(withName: "htDADStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDADStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softStoryPoleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDADSoil(on root: SCNNode) {
        if root.childNode(withName: "htDADSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDADSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStoryPoleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDADCloth(on root: SCNNode) {
        if root.childNode(withName: "htDADCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDADCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStoryPoleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDADBase(on root: SCNNode) {
        if root.childNode(withName: "htDADBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDADBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStoryPoleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDADShadow(on root: SCNNode) {
        if root.childNode(withName: "htDADShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDADShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStoryPoleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStoryPoleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
