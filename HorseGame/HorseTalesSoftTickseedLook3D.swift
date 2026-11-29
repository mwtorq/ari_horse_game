import SceneKit
import UIKit

/// Soft HT SoftTickseed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTickseedLook3D {

    static func applyAll(on root: SCNNode) {
        addTckBlooms(on: root)
        addTckStems(on: root)
        addTckLeaves(on: root)
        addTckBees(on: root)
        addTckDew(on: root)
        addTckGrass(on: root)
        addTckButterfly(on: root)
        addTckStone(on: root)
        addTckSoil(on: root)
        addTckCloth(on: root)
        addTckBase(on: root)
        addTckShadow(on: root)
        polishSoftTickseedMaterials(on: root)
    }

    private static func addTckBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTckBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTckBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTickseedBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTckStems(on root: SCNNode) {
        if root.childNode(withName: "htTckStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTckStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTickseedStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTckLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTckLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTckLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTickseedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTckBees(on root: SCNNode) {
        if root.childNode(withName: "htTckBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTckBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTickseedBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTckDew(on root: SCNNode) {
        if root.childNode(withName: "htTckDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTckDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTickseedDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTckGrass(on root: SCNNode) {
        if root.childNode(withName: "htTckGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTckGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTickseedGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTckButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTckButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTckButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTickseedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTckStone(on root: SCNNode) {
        if root.childNode(withName: "htTckStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTckStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTickseedStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTckSoil(on root: SCNNode) {
        if root.childNode(withName: "htTckSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTckSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTickseedSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTckCloth(on root: SCNNode) {
        if root.childNode(withName: "htTckCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTckCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTickseedCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTckBase(on root: SCNNode) {
        if root.childNode(withName: "htTckBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTckBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTickseedBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTckShadow(on root: SCNNode) {
        if root.childNode(withName: "htTckShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTckShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTickseedShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTickseedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
