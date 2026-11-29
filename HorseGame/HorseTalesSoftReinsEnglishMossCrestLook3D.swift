import SceneKit
import UIKit

/// Soft HT SoftReinsEnglishMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinsEnglishMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFIYBlooms(on: root)
        addFIYStems(on: root)
        addFIYLeaves(on: root)
        addFIYBees(on: root)
        addFIYDew(on: root)
        addFIYGrass(on: root)
        addFIYButterfly(on: root)
        addFIYStone(on: root)
        addFIYSoil(on: root)
        addFIYCloth(on: root)
        addFIYBase(on: root)
        addFIYShadow(on: root)
        polishSoftReinsEnglishMossCrestMaterials(on: root)
    }

    private static func addFIYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFIYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinsEnglishMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIYStems(on root: SCNNode) {
        if root.childNode(withName: "htFIYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinsEnglishMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFIYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinsEnglishMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFIYBees(on root: SCNNode) {
        if root.childNode(withName: "htFIYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinsEnglishMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIYDew(on root: SCNNode) {
        if root.childNode(withName: "htFIYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinsEnglishMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFIYGrass(on root: SCNNode) {
        if root.childNode(withName: "htFIYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinsEnglishMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFIYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFIYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinsEnglishMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIYStone(on root: SCNNode) {
        if root.childNode(withName: "htFIYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinsEnglishMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIYSoil(on root: SCNNode) {
        if root.childNode(withName: "htFIYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softReinsEnglishMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIYCloth(on root: SCNNode) {
        if root.childNode(withName: "htFIYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softReinsEnglishMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIYBase(on root: SCNNode) {
        if root.childNode(withName: "htFIYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softReinsEnglishMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIYShadow(on root: SCNNode) {
        if root.childNode(withName: "htFIYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softReinsEnglishMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinsEnglishMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
