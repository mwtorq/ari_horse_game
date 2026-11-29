import SceneKit
import UIKit

/// Soft HT SoftEmmer accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmmerLook3D {

    static func applyAll(on root: SCNNode) {
        addSemBlooms(on: root)
        addSemStems(on: root)
        addSemLeaves(on: root)
        addSemBees(on: root)
        addSemDew(on: root)
        addSemGrass(on: root)
        addSemButterfly(on: root)
        addSemStone(on: root)
        addSemSoil(on: root)
        addSemCloth(on: root)
        addSemBase(on: root)
        addSemShadow(on: root)
        polishSoftEmmerMaterials(on: root)
    }

    private static func addSemBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSemBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSemBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmmerBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSemStems(on root: SCNNode) {
        if root.childNode(withName: "htSemStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSemStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmmerStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSemLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSemLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSemLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmmerLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSemBees(on root: SCNNode) {
        if root.childNode(withName: "htSemBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSemBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmmerBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSemDew(on root: SCNNode) {
        if root.childNode(withName: "htSemDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSemDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmmerDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSemGrass(on root: SCNNode) {
        if root.childNode(withName: "htSemGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSemGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmmerGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSemButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSemButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSemButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmmerButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSemStone(on root: SCNNode) {
        if root.childNode(withName: "htSemStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSemStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmmerStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSemSoil(on root: SCNNode) {
        if root.childNode(withName: "htSemSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSemSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEmmerSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSemCloth(on root: SCNNode) {
        if root.childNode(withName: "htSemCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSemCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEmmerCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSemBase(on root: SCNNode) {
        if root.childNode(withName: "htSemBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSemBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEmmerBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSemShadow(on root: SCNNode) {
        if root.childNode(withName: "htSemShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSemShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEmmerShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmmerMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
