import SceneKit
import UIKit

/// Soft HT SoftAcornSquash accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAcornSquashLook3D {

    static func applyAll(on root: SCNNode) {
        addAcsBlooms(on: root)
        addAcsStems(on: root)
        addAcsLeaves(on: root)
        addAcsBees(on: root)
        addAcsDew(on: root)
        addAcsGrass(on: root)
        addAcsButterfly(on: root)
        addAcsStone(on: root)
        addAcsSoil(on: root)
        addAcsCloth(on: root)
        addAcsBase(on: root)
        addAcsShadow(on: root)
        polishSoftAcornSquashMaterials(on: root)
    }

    private static func addAcsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAcsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcsBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAcornSquashBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAcsStems(on root: SCNNode) {
        if root.childNode(withName: "htAcsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcsStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAcornSquashStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAcsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAcsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcsLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAcornSquashLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAcsBees(on root: SCNNode) {
        if root.childNode(withName: "htAcsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcsBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAcornSquashBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAcsDew(on root: SCNNode) {
        if root.childNode(withName: "htAcsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcsDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAcornSquashDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAcsGrass(on root: SCNNode) {
        if root.childNode(withName: "htAcsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcsGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAcornSquashGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAcsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAcsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcsButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAcornSquashButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAcsStone(on root: SCNNode) {
        if root.childNode(withName: "htAcsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcsStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAcornSquashStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAcsSoil(on root: SCNNode) {
        if root.childNode(withName: "htAcsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcsSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAcornSquashSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAcsCloth(on root: SCNNode) {
        if root.childNode(withName: "htAcsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcsCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAcornSquashCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAcsBase(on root: SCNNode) {
        if root.childNode(withName: "htAcsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcsBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAcornSquashBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAcsShadow(on root: SCNNode) {
        if root.childNode(withName: "htAcsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAcsShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAcornSquashShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAcornSquashMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
