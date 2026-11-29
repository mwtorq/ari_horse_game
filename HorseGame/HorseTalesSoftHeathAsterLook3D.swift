import SceneKit
import UIKit

/// Soft HT SoftHeathAster accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHeathAsterLook3D {

    static func applyAll(on root: SCNNode) {
        addHasBlooms(on: root)
        addHasStems(on: root)
        addHasLeaves(on: root)
        addHasBees(on: root)
        addHasDew(on: root)
        addHasGrass(on: root)
        addHasButterfly(on: root)
        addHasStone(on: root)
        addHasSoil(on: root)
        addHasCloth(on: root)
        addHasBase(on: root)
        addHasShadow(on: root)
        polishSoftHeathAsterMaterials(on: root)
    }

    private static func addHasBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHasBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHasBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHeathAsterBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHasStems(on root: SCNNode) {
        if root.childNode(withName: "htHasStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHasStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHeathAsterStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHasLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHasLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHasLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHeathAsterLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHasBees(on root: SCNNode) {
        if root.childNode(withName: "htHasBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHasBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHeathAsterBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHasDew(on root: SCNNode) {
        if root.childNode(withName: "htHasDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHasDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHeathAsterDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHasGrass(on root: SCNNode) {
        if root.childNode(withName: "htHasGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHasGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHeathAsterGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHasButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHasButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHasButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHeathAsterButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHasStone(on root: SCNNode) {
        if root.childNode(withName: "htHasStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHasStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHeathAsterStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHasSoil(on root: SCNNode) {
        if root.childNode(withName: "htHasSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHasSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHeathAsterSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHasCloth(on root: SCNNode) {
        if root.childNode(withName: "htHasCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHasCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHeathAsterCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHasBase(on root: SCNNode) {
        if root.childNode(withName: "htHasBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHasBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHeathAsterBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHasShadow(on root: SCNNode) {
        if root.childNode(withName: "htHasShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHasShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHeathAsterShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHeathAsterMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
