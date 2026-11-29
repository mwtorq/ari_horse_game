import SceneKit
import UIKit

/// Soft HT SoftConditionerWashMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftConditionerWashMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFRYBlooms(on: root)
        addFRYStems(on: root)
        addFRYLeaves(on: root)
        addFRYBees(on: root)
        addFRYDew(on: root)
        addFRYGrass(on: root)
        addFRYButterfly(on: root)
        addFRYStone(on: root)
        addFRYSoil(on: root)
        addFRYCloth(on: root)
        addFRYBase(on: root)
        addFRYShadow(on: root)
        polishSoftConditionerWashMossCrestMaterials(on: root)
    }

    private static func addFRYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFRYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softConditionerWashMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRYStems(on root: SCNNode) {
        if root.childNode(withName: "htFRYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softConditionerWashMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFRYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softConditionerWashMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFRYBees(on root: SCNNode) {
        if root.childNode(withName: "htFRYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softConditionerWashMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRYDew(on root: SCNNode) {
        if root.childNode(withName: "htFRYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softConditionerWashMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFRYGrass(on root: SCNNode) {
        if root.childNode(withName: "htFRYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softConditionerWashMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFRYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFRYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softConditionerWashMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRYStone(on root: SCNNode) {
        if root.childNode(withName: "htFRYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softConditionerWashMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRYSoil(on root: SCNNode) {
        if root.childNode(withName: "htFRYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softConditionerWashMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRYCloth(on root: SCNNode) {
        if root.childNode(withName: "htFRYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softConditionerWashMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRYBase(on root: SCNNode) {
        if root.childNode(withName: "htFRYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softConditionerWashMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRYShadow(on root: SCNNode) {
        if root.childNode(withName: "htFRYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softConditionerWashMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftConditionerWashMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
