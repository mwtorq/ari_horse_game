import SceneKit
import UIKit

/// Soft HT SoftStoneCircleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStoneCircleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCbmBlooms(on: root)
        addCbmStems(on: root)
        addCbmLeaves(on: root)
        addCbmBees(on: root)
        addCbmDew(on: root)
        addCbmGrass(on: root)
        addCbmButterfly(on: root)
        addCbmStone(on: root)
        addCbmSoil(on: root)
        addCbmCloth(on: root)
        addCbmBase(on: root)
        addCbmShadow(on: root)
        polishSoftStoneCircleMossCrestMaterials(on: root)
    }

    private static func addCbmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCbmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbmBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStoneCircleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCbmStems(on root: SCNNode) {
        if root.childNode(withName: "htCbmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbmStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStoneCircleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCbmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCbmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbmLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStoneCircleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCbmBees(on root: SCNNode) {
        if root.childNode(withName: "htCbmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbmBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStoneCircleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCbmDew(on root: SCNNode) {
        if root.childNode(withName: "htCbmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbmDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStoneCircleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCbmGrass(on root: SCNNode) {
        if root.childNode(withName: "htCbmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbmGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStoneCircleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCbmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCbmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbmButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStoneCircleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCbmStone(on root: SCNNode) {
        if root.childNode(withName: "htCbmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbmStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStoneCircleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCbmSoil(on root: SCNNode) {
        if root.childNode(withName: "htCbmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbmSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStoneCircleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCbmCloth(on root: SCNNode) {
        if root.childNode(withName: "htCbmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbmCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStoneCircleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCbmBase(on root: SCNNode) {
        if root.childNode(withName: "htCbmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbmBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStoneCircleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCbmShadow(on root: SCNNode) {
        if root.childNode(withName: "htCbmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCbmShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStoneCircleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStoneCircleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
