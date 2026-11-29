import SceneKit
import UIKit

/// Soft HT SoftEquineFusionMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEquineFusionMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFACBlooms(on: root)
        addFACStems(on: root)
        addFACLeaves(on: root)
        addFACBees(on: root)
        addFACDew(on: root)
        addFACGrass(on: root)
        addFACButterfly(on: root)
        addFACStone(on: root)
        addFACSoil(on: root)
        addFACCloth(on: root)
        addFACBase(on: root)
        addFACShadow(on: root)
        polishSoftEquineFusionMossCrestMaterials(on: root)
    }

    private static func addFACBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFACBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFACBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softEquineFusionMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFACStems(on root: SCNNode) {
        if root.childNode(withName: "htFACStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFACStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softEquineFusionMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFACLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFACLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFACLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softEquineFusionMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFACBees(on root: SCNNode) {
        if root.childNode(withName: "htFACBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFACBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softEquineFusionMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFACDew(on root: SCNNode) {
        if root.childNode(withName: "htFACDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFACDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softEquineFusionMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFACGrass(on root: SCNNode) {
        if root.childNode(withName: "htFACGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFACGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softEquineFusionMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFACButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFACButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFACButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softEquineFusionMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFACStone(on root: SCNNode) {
        if root.childNode(withName: "htFACStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFACStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softEquineFusionMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFACSoil(on root: SCNNode) {
        if root.childNode(withName: "htFACSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFACSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEquineFusionMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFACCloth(on root: SCNNode) {
        if root.childNode(withName: "htFACCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFACCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEquineFusionMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFACBase(on root: SCNNode) {
        if root.childNode(withName: "htFACBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFACBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEquineFusionMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFACShadow(on root: SCNNode) {
        if root.childNode(withName: "htFACShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFACShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEquineFusionMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEquineFusionMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
