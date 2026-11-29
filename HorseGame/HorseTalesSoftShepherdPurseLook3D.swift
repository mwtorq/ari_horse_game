import SceneKit
import UIKit

/// Soft HT SoftShepherdPurse accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShepherdPurseLook3D {

    static func applyAll(on root: SCNNode) {
        addShpBlooms(on: root)
        addShpStems(on: root)
        addShpLeaves(on: root)
        addShpBees(on: root)
        addShpDew(on: root)
        addShpGrass(on: root)
        addShpButterfly(on: root)
        addShpStone(on: root)
        addShpSoil(on: root)
        addShpCloth(on: root)
        addShpBase(on: root)
        addShpShadow(on: root)
        polishSoftShepherdPurseMaterials(on: root)
    }

    private static func addShpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htShpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShpBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softShepherdPurseBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShpStems(on root: SCNNode) {
        if root.childNode(withName: "htShpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShpStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softShepherdPurseStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htShpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShpLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softShepherdPurseLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addShpBees(on root: SCNNode) {
        if root.childNode(withName: "htShpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShpBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softShepherdPurseBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShpDew(on root: SCNNode) {
        if root.childNode(withName: "htShpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShpDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softShepherdPurseDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addShpGrass(on root: SCNNode) {
        if root.childNode(withName: "htShpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShpGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softShepherdPurseGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addShpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htShpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShpButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softShepherdPurseButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShpStone(on root: SCNNode) {
        if root.childNode(withName: "htShpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShpStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softShepherdPurseStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShpSoil(on root: SCNNode) {
        if root.childNode(withName: "htShpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShpSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShepherdPurseSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShpCloth(on root: SCNNode) {
        if root.childNode(withName: "htShpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShpCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShepherdPurseCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShpBase(on root: SCNNode) {
        if root.childNode(withName: "htShpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShpBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShepherdPurseBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShpShadow(on root: SCNNode) {
        if root.childNode(withName: "htShpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShpShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShepherdPurseShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShepherdPurseMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
