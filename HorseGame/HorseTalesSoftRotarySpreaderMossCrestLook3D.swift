import SceneKit
import UIKit

/// Soft HT SoftRotarySpreaderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRotarySpreaderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDMUBlooms(on: root)
        addDMUStems(on: root)
        addDMULeaves(on: root)
        addDMUBees(on: root)
        addDMUDew(on: root)
        addDMUGrass(on: root)
        addDMUButterfly(on: root)
        addDMUStone(on: root)
        addDMUSoil(on: root)
        addDMUCloth(on: root)
        addDMUBase(on: root)
        addDMUShadow(on: root)
        polishSoftRotarySpreaderMossCrestMaterials(on: root)
    }

    private static func addDMUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDMUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRotarySpreaderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMUStems(on root: SCNNode) {
        if root.childNode(withName: "htDMUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRotarySpreaderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMULeaves(on root: SCNNode) {
        if root.childNode(withName: "htDMULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRotarySpreaderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDMUBees(on root: SCNNode) {
        if root.childNode(withName: "htDMUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRotarySpreaderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMUDew(on root: SCNNode) {
        if root.childNode(withName: "htDMUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRotarySpreaderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDMUGrass(on root: SCNNode) {
        if root.childNode(withName: "htDMUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRotarySpreaderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDMUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDMUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRotarySpreaderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMUStone(on root: SCNNode) {
        if root.childNode(withName: "htDMUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRotarySpreaderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMUSoil(on root: SCNNode) {
        if root.childNode(withName: "htDMUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRotarySpreaderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMUCloth(on root: SCNNode) {
        if root.childNode(withName: "htDMUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRotarySpreaderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMUBase(on root: SCNNode) {
        if root.childNode(withName: "htDMUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRotarySpreaderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMUShadow(on root: SCNNode) {
        if root.childNode(withName: "htDMUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRotarySpreaderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRotarySpreaderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
