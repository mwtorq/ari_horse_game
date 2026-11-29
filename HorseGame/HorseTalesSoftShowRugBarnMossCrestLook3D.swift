import SceneKit
import UIKit

/// Soft HT SoftShowRugBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShowRugBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFHUBlooms(on: root)
        addFHUStems(on: root)
        addFHULeaves(on: root)
        addFHUBees(on: root)
        addFHUDew(on: root)
        addFHUGrass(on: root)
        addFHUButterfly(on: root)
        addFHUStone(on: root)
        addFHUSoil(on: root)
        addFHUCloth(on: root)
        addFHUBase(on: root)
        addFHUShadow(on: root)
        polishSoftShowRugBarnMossCrestMaterials(on: root)
    }

    private static func addFHUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFHUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softShowRugBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHUStems(on root: SCNNode) {
        if root.childNode(withName: "htFHUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softShowRugBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHULeaves(on root: SCNNode) {
        if root.childNode(withName: "htFHULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softShowRugBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFHUBees(on root: SCNNode) {
        if root.childNode(withName: "htFHUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softShowRugBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHUDew(on root: SCNNode) {
        if root.childNode(withName: "htFHUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softShowRugBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFHUGrass(on root: SCNNode) {
        if root.childNode(withName: "htFHUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softShowRugBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFHUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFHUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softShowRugBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHUStone(on root: SCNNode) {
        if root.childNode(withName: "htFHUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softShowRugBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHUSoil(on root: SCNNode) {
        if root.childNode(withName: "htFHUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShowRugBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHUCloth(on root: SCNNode) {
        if root.childNode(withName: "htFHUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShowRugBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHUBase(on root: SCNNode) {
        if root.childNode(withName: "htFHUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShowRugBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHUShadow(on root: SCNNode) {
        if root.childNode(withName: "htFHUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShowRugBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShowRugBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
