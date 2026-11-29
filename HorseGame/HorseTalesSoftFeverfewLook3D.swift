import SceneKit
import UIKit

/// Soft HT SoftFeverfew accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeverfewLook3D {

    static func applyAll(on root: SCNNode) {
        addFvfBlooms(on: root)
        addFvfStems(on: root)
        addFvfLeaves(on: root)
        addFvfBees(on: root)
        addFvfDew(on: root)
        addFvfGrass(on: root)
        addFvfButterfly(on: root)
        addFvfStone(on: root)
        addFvfSoil(on: root)
        addFvfCloth(on: root)
        addFvfBase(on: root)
        addFvfShadow(on: root)
        polishSoftFeverfewMaterials(on: root)
    }

    private static func addFvfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFvfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFvfBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeverfewBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFvfStems(on root: SCNNode) {
        if root.childNode(withName: "htFvfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFvfStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeverfewStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFvfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFvfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFvfLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeverfewLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFvfBees(on root: SCNNode) {
        if root.childNode(withName: "htFvfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFvfBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeverfewBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFvfDew(on root: SCNNode) {
        if root.childNode(withName: "htFvfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFvfDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeverfewDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFvfGrass(on root: SCNNode) {
        if root.childNode(withName: "htFvfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFvfGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeverfewGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFvfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFvfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFvfButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeverfewButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFvfStone(on root: SCNNode) {
        if root.childNode(withName: "htFvfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFvfStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeverfewStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFvfSoil(on root: SCNNode) {
        if root.childNode(withName: "htFvfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFvfSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFeverfewSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFvfCloth(on root: SCNNode) {
        if root.childNode(withName: "htFvfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFvfCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFeverfewCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFvfBase(on root: SCNNode) {
        if root.childNode(withName: "htFvfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFvfBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFeverfewBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFvfShadow(on root: SCNNode) {
        if root.childNode(withName: "htFvfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFvfShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFeverfewShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeverfewMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
