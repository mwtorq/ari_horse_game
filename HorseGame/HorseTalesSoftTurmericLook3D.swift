import SceneKit
import UIKit

/// Soft HT SoftTurmeric accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTurmericLook3D {

    static func applyAll(on root: SCNNode) {
        addTrmBlooms(on: root)
        addTrmStems(on: root)
        addTrmLeaves(on: root)
        addTrmBees(on: root)
        addTrmDew(on: root)
        addTrmGrass(on: root)
        addTrmButterfly(on: root)
        addTrmStone(on: root)
        addTrmSoil(on: root)
        addTrmCloth(on: root)
        addTrmBase(on: root)
        addTrmShadow(on: root)
        polishSoftTurmericMaterials(on: root)
    }

    private static func addTrmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTrmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrmBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTurmericBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrmStems(on root: SCNNode) {
        if root.childNode(withName: "htTrmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrmStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTurmericStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTrmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTrmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrmLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTurmericLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTrmBees(on root: SCNNode) {
        if root.childNode(withName: "htTrmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrmBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTurmericBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrmDew(on root: SCNNode) {
        if root.childNode(withName: "htTrmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrmDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTurmericDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTrmGrass(on root: SCNNode) {
        if root.childNode(withName: "htTrmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrmGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTurmericGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTrmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTrmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrmButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTurmericButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrmStone(on root: SCNNode) {
        if root.childNode(withName: "htTrmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrmStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTurmericStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTrmSoil(on root: SCNNode) {
        if root.childNode(withName: "htTrmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrmSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurmericSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrmCloth(on root: SCNNode) {
        if root.childNode(withName: "htTrmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrmCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurmericCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrmBase(on root: SCNNode) {
        if root.childNode(withName: "htTrmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrmBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurmericBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrmShadow(on root: SCNNode) {
        if root.childNode(withName: "htTrmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrmShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurmericShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTurmericMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
