import SceneKit
import UIKit

/// Soft HT SoftGarbanzo accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGarbanzoLook3D {

    static func applyAll(on root: SCNNode) {
        addSgbBlooms(on: root)
        addSgbStems(on: root)
        addSgbLeaves(on: root)
        addSgbBees(on: root)
        addSgbDew(on: root)
        addSgbGrass(on: root)
        addSgbButterfly(on: root)
        addSgbStone(on: root)
        addSgbSoil(on: root)
        addSgbCloth(on: root)
        addSgbBase(on: root)
        addSgbShadow(on: root)
        polishSoftGarbanzoMaterials(on: root)
    }

    private static func addSgbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSgbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGarbanzoBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSgbStems(on root: SCNNode) {
        if root.childNode(withName: "htSgbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGarbanzoStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSgbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSgbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGarbanzoLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSgbBees(on root: SCNNode) {
        if root.childNode(withName: "htSgbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGarbanzoBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSgbDew(on root: SCNNode) {
        if root.childNode(withName: "htSgbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGarbanzoDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSgbGrass(on root: SCNNode) {
        if root.childNode(withName: "htSgbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGarbanzoGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSgbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSgbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGarbanzoButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSgbStone(on root: SCNNode) {
        if root.childNode(withName: "htSgbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGarbanzoStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSgbSoil(on root: SCNNode) {
        if root.childNode(withName: "htSgbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGarbanzoSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSgbCloth(on root: SCNNode) {
        if root.childNode(withName: "htSgbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGarbanzoCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSgbBase(on root: SCNNode) {
        if root.childNode(withName: "htSgbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGarbanzoBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSgbShadow(on root: SCNNode) {
        if root.childNode(withName: "htSgbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGarbanzoShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGarbanzoMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
