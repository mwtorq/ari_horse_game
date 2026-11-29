import SceneKit
import UIKit

/// Soft HT SoftCardinalStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCardinalStemLook3D {

    static func applyAll(on root: SCNNode) {
        addCdsBlooms(on: root)
        addCdsStems(on: root)
        addCdsLeaves(on: root)
        addCdsBees(on: root)
        addCdsDew(on: root)
        addCdsGrass(on: root)
        addCdsButterfly(on: root)
        addCdsStone(on: root)
        addCdsSoil(on: root)
        addCdsCloth(on: root)
        addCdsBase(on: root)
        addCdsShadow(on: root)
        polishSoftCardinalStemMaterials(on: root)
    }

    private static func addCdsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCdsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdsBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCardinalStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCdsStems(on root: SCNNode) {
        if root.childNode(withName: "htCdsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdsStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCardinalStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCdsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCdsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdsLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCardinalStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCdsBees(on root: SCNNode) {
        if root.childNode(withName: "htCdsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdsBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCardinalStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCdsDew(on root: SCNNode) {
        if root.childNode(withName: "htCdsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdsDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCardinalStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCdsGrass(on root: SCNNode) {
        if root.childNode(withName: "htCdsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdsGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCardinalStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCdsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCdsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdsButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCardinalStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCdsStone(on root: SCNNode) {
        if root.childNode(withName: "htCdsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdsStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCardinalStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCdsSoil(on root: SCNNode) {
        if root.childNode(withName: "htCdsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdsSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCdsCloth(on root: SCNNode) {
        if root.childNode(withName: "htCdsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdsCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCdsBase(on root: SCNNode) {
        if root.childNode(withName: "htCdsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdsBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCdsShadow(on root: SCNNode) {
        if root.childNode(withName: "htCdsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCdsShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCardinalStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
