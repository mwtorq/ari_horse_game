import SceneKit
import UIKit

/// Soft HT SoftEspalierMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEspalierMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKsxBlooms(on: root)
        addKsxStems(on: root)
        addKsxLeaves(on: root)
        addKsxBees(on: root)
        addKsxDew(on: root)
        addKsxGrass(on: root)
        addKsxButterfly(on: root)
        addKsxStone(on: root)
        addKsxSoil(on: root)
        addKsxCloth(on: root)
        addKsxBase(on: root)
        addKsxShadow(on: root)
        polishSoftEspalierMossCrestMaterials(on: root)
    }

    private static func addKsxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKsxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKsxBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softEspalierMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKsxStems(on root: SCNNode) {
        if root.childNode(withName: "htKsxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKsxStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softEspalierMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKsxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKsxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKsxLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softEspalierMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKsxBees(on root: SCNNode) {
        if root.childNode(withName: "htKsxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKsxBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softEspalierMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKsxDew(on root: SCNNode) {
        if root.childNode(withName: "htKsxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKsxDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softEspalierMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKsxGrass(on root: SCNNode) {
        if root.childNode(withName: "htKsxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKsxGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softEspalierMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKsxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKsxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKsxButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softEspalierMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKsxStone(on root: SCNNode) {
        if root.childNode(withName: "htKsxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKsxStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softEspalierMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKsxSoil(on root: SCNNode) {
        if root.childNode(withName: "htKsxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKsxSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEspalierMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKsxCloth(on root: SCNNode) {
        if root.childNode(withName: "htKsxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKsxCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEspalierMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKsxBase(on root: SCNNode) {
        if root.childNode(withName: "htKsxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKsxBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEspalierMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKsxShadow(on root: SCNNode) {
        if root.childNode(withName: "htKsxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKsxShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEspalierMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEspalierMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
