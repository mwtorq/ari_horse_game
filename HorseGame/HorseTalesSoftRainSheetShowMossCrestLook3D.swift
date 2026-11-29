import SceneKit
import UIKit

/// Soft HT SoftRainSheetShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRainSheetShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFTQBlooms(on: root)
        addFTQStems(on: root)
        addFTQLeaves(on: root)
        addFTQBees(on: root)
        addFTQDew(on: root)
        addFTQGrass(on: root)
        addFTQButterfly(on: root)
        addFTQStone(on: root)
        addFTQSoil(on: root)
        addFTQCloth(on: root)
        addFTQBase(on: root)
        addFTQShadow(on: root)
        polishSoftRainSheetShowMossCrestMaterials(on: root)
    }

    private static func addFTQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFTQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRainSheetShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTQStems(on root: SCNNode) {
        if root.childNode(withName: "htFTQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRainSheetShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFTQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRainSheetShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFTQBees(on root: SCNNode) {
        if root.childNode(withName: "htFTQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRainSheetShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTQDew(on root: SCNNode) {
        if root.childNode(withName: "htFTQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRainSheetShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFTQGrass(on root: SCNNode) {
        if root.childNode(withName: "htFTQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRainSheetShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFTQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFTQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRainSheetShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTQStone(on root: SCNNode) {
        if root.childNode(withName: "htFTQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRainSheetShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTQSoil(on root: SCNNode) {
        if root.childNode(withName: "htFTQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRainSheetShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTQCloth(on root: SCNNode) {
        if root.childNode(withName: "htFTQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRainSheetShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTQBase(on root: SCNNode) {
        if root.childNode(withName: "htFTQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRainSheetShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTQShadow(on root: SCNNode) {
        if root.childNode(withName: "htFTQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRainSheetShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRainSheetShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
