import SceneKit
import UIKit

/// Soft HT SoftSorghum accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSorghumLook3D {

    static func applyAll(on root: SCNNode) {
        addSrgBlooms(on: root)
        addSrgStems(on: root)
        addSrgLeaves(on: root)
        addSrgBees(on: root)
        addSrgDew(on: root)
        addSrgGrass(on: root)
        addSrgButterfly(on: root)
        addSrgStone(on: root)
        addSrgSoil(on: root)
        addSrgCloth(on: root)
        addSrgBase(on: root)
        addSrgShadow(on: root)
        polishSoftSorghumMaterials(on: root)
    }

    private static func addSrgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSrgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrgBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSorghumBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSrgStems(on root: SCNNode) {
        if root.childNode(withName: "htSrgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrgStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSorghumStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSrgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSrgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrgLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSorghumLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSrgBees(on root: SCNNode) {
        if root.childNode(withName: "htSrgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrgBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSorghumBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSrgDew(on root: SCNNode) {
        if root.childNode(withName: "htSrgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrgDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSorghumDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSrgGrass(on root: SCNNode) {
        if root.childNode(withName: "htSrgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrgGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSorghumGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSrgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSrgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrgButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSorghumButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSrgStone(on root: SCNNode) {
        if root.childNode(withName: "htSrgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrgStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSorghumStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSrgSoil(on root: SCNNode) {
        if root.childNode(withName: "htSrgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrgSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSorghumSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSrgCloth(on root: SCNNode) {
        if root.childNode(withName: "htSrgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrgCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSorghumCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSrgBase(on root: SCNNode) {
        if root.childNode(withName: "htSrgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrgBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSorghumBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSrgShadow(on root: SCNNode) {
        if root.childNode(withName: "htSrgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrgShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSorghumShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSorghumMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
