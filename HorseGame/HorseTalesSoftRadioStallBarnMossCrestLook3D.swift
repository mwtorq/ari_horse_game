import SceneKit
import UIKit

/// Soft HT SoftRadioStallBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRadioStallBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFRQBlooms(on: root)
        addFRQStems(on: root)
        addFRQLeaves(on: root)
        addFRQBees(on: root)
        addFRQDew(on: root)
        addFRQGrass(on: root)
        addFRQButterfly(on: root)
        addFRQStone(on: root)
        addFRQSoil(on: root)
        addFRQCloth(on: root)
        addFRQBase(on: root)
        addFRQShadow(on: root)
        polishSoftRadioStallBarnMossCrestMaterials(on: root)
    }

    private static func addFRQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFRQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRadioStallBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRQStems(on root: SCNNode) {
        if root.childNode(withName: "htFRQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRadioStallBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFRQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRadioStallBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFRQBees(on root: SCNNode) {
        if root.childNode(withName: "htFRQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRadioStallBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRQDew(on root: SCNNode) {
        if root.childNode(withName: "htFRQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRadioStallBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFRQGrass(on root: SCNNode) {
        if root.childNode(withName: "htFRQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRadioStallBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFRQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFRQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRadioStallBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRQStone(on root: SCNNode) {
        if root.childNode(withName: "htFRQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRadioStallBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRQSoil(on root: SCNNode) {
        if root.childNode(withName: "htFRQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRadioStallBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRQCloth(on root: SCNNode) {
        if root.childNode(withName: "htFRQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRadioStallBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRQBase(on root: SCNNode) {
        if root.childNode(withName: "htFRQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRadioStallBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRQShadow(on root: SCNNode) {
        if root.childNode(withName: "htFRQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRadioStallBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRadioStallBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
