import SceneKit
import UIKit

/// Soft HT SoftAniseSeed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAniseSeedLook3D {

    static func applyAll(on root: SCNNode) {
        addAnsBlooms(on: root)
        addAnsStems(on: root)
        addAnsLeaves(on: root)
        addAnsBees(on: root)
        addAnsDew(on: root)
        addAnsGrass(on: root)
        addAnsButterfly(on: root)
        addAnsStone(on: root)
        addAnsSoil(on: root)
        addAnsCloth(on: root)
        addAnsBase(on: root)
        addAnsShadow(on: root)
        polishSoftAniseSeedMaterials(on: root)
    }

    private static func addAnsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAnsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnsBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAniseSeedBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAnsStems(on root: SCNNode) {
        if root.childNode(withName: "htAnsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnsStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAniseSeedStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAnsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAnsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnsLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAniseSeedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAnsBees(on root: SCNNode) {
        if root.childNode(withName: "htAnsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnsBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAniseSeedBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAnsDew(on root: SCNNode) {
        if root.childNode(withName: "htAnsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnsDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAniseSeedDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAnsGrass(on root: SCNNode) {
        if root.childNode(withName: "htAnsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnsGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAniseSeedGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAnsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAnsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnsButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAniseSeedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAnsStone(on root: SCNNode) {
        if root.childNode(withName: "htAnsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnsStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAniseSeedStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAnsSoil(on root: SCNNode) {
        if root.childNode(withName: "htAnsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnsSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAniseSeedSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAnsCloth(on root: SCNNode) {
        if root.childNode(withName: "htAnsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnsCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAniseSeedCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAnsBase(on root: SCNNode) {
        if root.childNode(withName: "htAnsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnsBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAniseSeedBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAnsShadow(on root: SCNNode) {
        if root.childNode(withName: "htAnsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnsShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAniseSeedShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAniseSeedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
