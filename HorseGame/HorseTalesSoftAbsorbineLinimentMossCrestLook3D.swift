import SceneKit
import UIKit

/// Soft HT SoftAbsorbineLinimentMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAbsorbineLinimentMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFCYBlooms(on: root)
        addFCYStems(on: root)
        addFCYLeaves(on: root)
        addFCYBees(on: root)
        addFCYDew(on: root)
        addFCYGrass(on: root)
        addFCYButterfly(on: root)
        addFCYStone(on: root)
        addFCYSoil(on: root)
        addFCYCloth(on: root)
        addFCYBase(on: root)
        addFCYShadow(on: root)
        polishSoftAbsorbineLinimentMossCrestMaterials(on: root)
    }

    private static func addFCYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFCYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAbsorbineLinimentMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCYStems(on root: SCNNode) {
        if root.childNode(withName: "htFCYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAbsorbineLinimentMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFCYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAbsorbineLinimentMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFCYBees(on root: SCNNode) {
        if root.childNode(withName: "htFCYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAbsorbineLinimentMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCYDew(on root: SCNNode) {
        if root.childNode(withName: "htFCYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAbsorbineLinimentMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFCYGrass(on root: SCNNode) {
        if root.childNode(withName: "htFCYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAbsorbineLinimentMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFCYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFCYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAbsorbineLinimentMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCYStone(on root: SCNNode) {
        if root.childNode(withName: "htFCYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAbsorbineLinimentMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCYSoil(on root: SCNNode) {
        if root.childNode(withName: "htFCYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAbsorbineLinimentMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCYCloth(on root: SCNNode) {
        if root.childNode(withName: "htFCYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAbsorbineLinimentMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCYBase(on root: SCNNode) {
        if root.childNode(withName: "htFCYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAbsorbineLinimentMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCYShadow(on root: SCNNode) {
        if root.childNode(withName: "htFCYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAbsorbineLinimentMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAbsorbineLinimentMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
