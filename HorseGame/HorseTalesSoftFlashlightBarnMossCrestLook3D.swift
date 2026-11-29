import SceneKit
import UIKit

/// Soft HT SoftFlashlightBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlashlightBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFVUBlooms(on: root)
        addFVUStems(on: root)
        addFVULeaves(on: root)
        addFVUBees(on: root)
        addFVUDew(on: root)
        addFVUGrass(on: root)
        addFVUButterfly(on: root)
        addFVUStone(on: root)
        addFVUSoil(on: root)
        addFVUCloth(on: root)
        addFVUBase(on: root)
        addFVUShadow(on: root)
        polishSoftFlashlightBarnMossCrestMaterials(on: root)
    }

    private static func addFVUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFVUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlashlightBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVUStems(on root: SCNNode) {
        if root.childNode(withName: "htFVUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlashlightBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVULeaves(on root: SCNNode) {
        if root.childNode(withName: "htFVULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlashlightBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFVUBees(on root: SCNNode) {
        if root.childNode(withName: "htFVUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlashlightBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVUDew(on root: SCNNode) {
        if root.childNode(withName: "htFVUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlashlightBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFVUGrass(on root: SCNNode) {
        if root.childNode(withName: "htFVUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlashlightBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFVUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFVUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlashlightBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVUStone(on root: SCNNode) {
        if root.childNode(withName: "htFVUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlashlightBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVUSoil(on root: SCNNode) {
        if root.childNode(withName: "htFVUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlashlightBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVUCloth(on root: SCNNode) {
        if root.childNode(withName: "htFVUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlashlightBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVUBase(on root: SCNNode) {
        if root.childNode(withName: "htFVUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlashlightBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVUShadow(on root: SCNNode) {
        if root.childNode(withName: "htFVUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlashlightBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlashlightBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
