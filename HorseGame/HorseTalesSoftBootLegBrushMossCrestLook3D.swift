import SceneKit
import UIKit

/// Soft HT SoftBootLegBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLegBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHTKBlooms(on: root)
        addHTKStems(on: root)
        addHTKLeaves(on: root)
        addHTKBees(on: root)
        addHTKDew(on: root)
        addHTKGrass(on: root)
        addHTKButterfly(on: root)
        addHTKStone(on: root)
        addHTKSoil(on: root)
        addHTKCloth(on: root)
        addHTKBase(on: root)
        addHTKShadow(on: root)
        polishSoftBootLegBrushMossCrestMaterials(on: root)
    }

    private static func addHTKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHTKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLegBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTKStems(on root: SCNNode) {
        if root.childNode(withName: "htHTKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLegBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHTKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLegBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHTKBees(on root: SCNNode) {
        if root.childNode(withName: "htHTKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLegBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTKDew(on root: SCNNode) {
        if root.childNode(withName: "htHTKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLegBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHTKGrass(on root: SCNNode) {
        if root.childNode(withName: "htHTKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLegBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHTKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHTKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLegBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTKStone(on root: SCNNode) {
        if root.childNode(withName: "htHTKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLegBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTKSoil(on root: SCNNode) {
        if root.childNode(withName: "htHTKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootLegBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTKCloth(on root: SCNNode) {
        if root.childNode(withName: "htHTKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootLegBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTKBase(on root: SCNNode) {
        if root.childNode(withName: "htHTKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootLegBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTKShadow(on root: SCNNode) {
        if root.childNode(withName: "htHTKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootLegBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLegBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
