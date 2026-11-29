import SceneKit
import UIKit

/// Soft HT SoftRhodoniteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRhodoniteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHbqBlooms(on: root)
        addHbqStems(on: root)
        addHbqLeaves(on: root)
        addHbqBees(on: root)
        addHbqDew(on: root)
        addHbqGrass(on: root)
        addHbqButterfly(on: root)
        addHbqStone(on: root)
        addHbqSoil(on: root)
        addHbqCloth(on: root)
        addHbqBase(on: root)
        addHbqShadow(on: root)
        polishSoftRhodoniteMossCrestMaterials(on: root)
    }

    private static func addHbqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHbqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbqBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRhodoniteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHbqStems(on root: SCNNode) {
        if root.childNode(withName: "htHbqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbqStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRhodoniteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHbqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHbqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbqLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRhodoniteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHbqBees(on root: SCNNode) {
        if root.childNode(withName: "htHbqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbqBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRhodoniteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHbqDew(on root: SCNNode) {
        if root.childNode(withName: "htHbqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbqDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRhodoniteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHbqGrass(on root: SCNNode) {
        if root.childNode(withName: "htHbqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbqGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRhodoniteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHbqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHbqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbqButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRhodoniteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHbqStone(on root: SCNNode) {
        if root.childNode(withName: "htHbqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbqStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRhodoniteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHbqSoil(on root: SCNNode) {
        if root.childNode(withName: "htHbqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbqSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRhodoniteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHbqCloth(on root: SCNNode) {
        if root.childNode(withName: "htHbqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbqCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRhodoniteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHbqBase(on root: SCNNode) {
        if root.childNode(withName: "htHbqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbqBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRhodoniteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHbqShadow(on root: SCNNode) {
        if root.childNode(withName: "htHbqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbqShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRhodoniteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRhodoniteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
