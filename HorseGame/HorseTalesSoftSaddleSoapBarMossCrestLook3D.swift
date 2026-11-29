import SceneKit
import UIKit

/// Soft HT SoftSaddleSoapBarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleSoapBarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFEYBlooms(on: root)
        addFEYStems(on: root)
        addFEYLeaves(on: root)
        addFEYBees(on: root)
        addFEYDew(on: root)
        addFEYGrass(on: root)
        addFEYButterfly(on: root)
        addFEYStone(on: root)
        addFEYSoil(on: root)
        addFEYCloth(on: root)
        addFEYBase(on: root)
        addFEYShadow(on: root)
        polishSoftSaddleSoapBarMossCrestMaterials(on: root)
    }

    private static func addFEYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFEYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleSoapBarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEYStems(on root: SCNNode) {
        if root.childNode(withName: "htFEYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleSoapBarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFEYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleSoapBarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFEYBees(on root: SCNNode) {
        if root.childNode(withName: "htFEYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleSoapBarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEYDew(on root: SCNNode) {
        if root.childNode(withName: "htFEYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleSoapBarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFEYGrass(on root: SCNNode) {
        if root.childNode(withName: "htFEYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleSoapBarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFEYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFEYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleSoapBarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEYStone(on root: SCNNode) {
        if root.childNode(withName: "htFEYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleSoapBarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEYSoil(on root: SCNNode) {
        if root.childNode(withName: "htFEYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaddleSoapBarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEYCloth(on root: SCNNode) {
        if root.childNode(withName: "htFEYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaddleSoapBarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEYBase(on root: SCNNode) {
        if root.childNode(withName: "htFEYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaddleSoapBarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEYShadow(on root: SCNNode) {
        if root.childNode(withName: "htFEYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaddleSoapBarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleSoapBarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
