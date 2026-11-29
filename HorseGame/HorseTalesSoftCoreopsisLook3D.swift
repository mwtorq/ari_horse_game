import SceneKit
import UIKit

/// Soft HT SoftCoreopsis accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoreopsisLook3D {

    static func applyAll(on root: SCNNode) {
        addCrpBlooms(on: root)
        addCrpStems(on: root)
        addCrpLeaves(on: root)
        addCrpBees(on: root)
        addCrpDew(on: root)
        addCrpGrass(on: root)
        addCrpButterfly(on: root)
        addCrpStone(on: root)
        addCrpSoil(on: root)
        addCrpCloth(on: root)
        addCrpBase(on: root)
        addCrpShadow(on: root)
        polishSoftCoreopsisMaterials(on: root)
    }

    private static func addCrpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCrpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrpBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoreopsisBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrpStems(on root: SCNNode) {
        if root.childNode(withName: "htCrpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrpStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoreopsisStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCrpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCrpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrpLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoreopsisLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCrpBees(on root: SCNNode) {
        if root.childNode(withName: "htCrpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrpBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoreopsisBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrpDew(on root: SCNNode) {
        if root.childNode(withName: "htCrpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrpDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoreopsisDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCrpGrass(on root: SCNNode) {
        if root.childNode(withName: "htCrpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrpGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoreopsisGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCrpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCrpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrpButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoreopsisButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrpStone(on root: SCNNode) {
        if root.childNode(withName: "htCrpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrpStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoreopsisStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCrpSoil(on root: SCNNode) {
        if root.childNode(withName: "htCrpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrpSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoreopsisSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrpCloth(on root: SCNNode) {
        if root.childNode(withName: "htCrpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrpCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoreopsisCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrpBase(on root: SCNNode) {
        if root.childNode(withName: "htCrpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrpBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoreopsisBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrpShadow(on root: SCNNode) {
        if root.childNode(withName: "htCrpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrpShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCoreopsisShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoreopsisMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
