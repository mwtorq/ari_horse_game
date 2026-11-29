import SceneKit
import UIKit

/// Soft HT SoftPeppergrass accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPeppergrassLook3D {

    static func applyAll(on root: SCNNode) {
        addPpgBlooms(on: root)
        addPpgStems(on: root)
        addPpgLeaves(on: root)
        addPpgBees(on: root)
        addPpgDew(on: root)
        addPpgGrass(on: root)
        addPpgButterfly(on: root)
        addPpgStone(on: root)
        addPpgSoil(on: root)
        addPpgCloth(on: root)
        addPpgBase(on: root)
        addPpgShadow(on: root)
        polishSoftPeppergrassMaterials(on: root)
    }

    private static func addPpgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPpgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpgBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPeppergrassBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpgStems(on root: SCNNode) {
        if root.childNode(withName: "htPpgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpgStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPeppergrassStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPpgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPpgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpgLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPeppergrassLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPpgBees(on root: SCNNode) {
        if root.childNode(withName: "htPpgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpgBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPeppergrassBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpgDew(on root: SCNNode) {
        if root.childNode(withName: "htPpgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpgDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPeppergrassDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPpgGrass(on root: SCNNode) {
        if root.childNode(withName: "htPpgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpgGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPeppergrassGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPpgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPpgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpgButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPeppergrassButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpgStone(on root: SCNNode) {
        if root.childNode(withName: "htPpgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpgStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPeppergrassStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPpgSoil(on root: SCNNode) {
        if root.childNode(withName: "htPpgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpgSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeppergrassSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpgCloth(on root: SCNNode) {
        if root.childNode(withName: "htPpgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpgCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeppergrassCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpgBase(on root: SCNNode) {
        if root.childNode(withName: "htPpgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpgBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeppergrassBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpgShadow(on root: SCNNode) {
        if root.childNode(withName: "htPpgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpgShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeppergrassShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPeppergrassMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
