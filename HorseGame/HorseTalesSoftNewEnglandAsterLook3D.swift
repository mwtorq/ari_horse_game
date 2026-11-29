import SceneKit
import UIKit

/// Soft HT SoftNewEnglandAster accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNewEnglandAsterLook3D {

    static func applyAll(on root: SCNNode) {
        addNenBlooms(on: root)
        addNenStems(on: root)
        addNenLeaves(on: root)
        addNenBees(on: root)
        addNenDew(on: root)
        addNenGrass(on: root)
        addNenButterfly(on: root)
        addNenStone(on: root)
        addNenSoil(on: root)
        addNenCloth(on: root)
        addNenBase(on: root)
        addNenShadow(on: root)
        polishSoftNewEnglandAsterMaterials(on: root)
    }

    private static func addNenBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNenBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNenBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNewEnglandAsterBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNenStems(on root: SCNNode) {
        if root.childNode(withName: "htNenStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNenStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNewEnglandAsterStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNenLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNenLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNenLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNewEnglandAsterLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNenBees(on root: SCNNode) {
        if root.childNode(withName: "htNenBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNenBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNewEnglandAsterBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNenDew(on root: SCNNode) {
        if root.childNode(withName: "htNenDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNenDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNewEnglandAsterDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNenGrass(on root: SCNNode) {
        if root.childNode(withName: "htNenGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNenGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNewEnglandAsterGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNenButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNenButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNenButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNewEnglandAsterButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNenStone(on root: SCNNode) {
        if root.childNode(withName: "htNenStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNenStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNewEnglandAsterStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNenSoil(on root: SCNNode) {
        if root.childNode(withName: "htNenSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNenSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNewEnglandAsterSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNenCloth(on root: SCNNode) {
        if root.childNode(withName: "htNenCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNenCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNewEnglandAsterCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNenBase(on root: SCNNode) {
        if root.childNode(withName: "htNenBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNenBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNewEnglandAsterBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNenShadow(on root: SCNNode) {
        if root.childNode(withName: "htNenShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNenShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNewEnglandAsterShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNewEnglandAsterMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
