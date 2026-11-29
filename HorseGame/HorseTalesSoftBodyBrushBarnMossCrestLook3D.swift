import SceneKit
import UIKit

/// Soft HT SoftBodyBrushBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBodyBrushBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFFKBlooms(on: root)
        addFFKStems(on: root)
        addFFKLeaves(on: root)
        addFFKBees(on: root)
        addFFKDew(on: root)
        addFFKGrass(on: root)
        addFFKButterfly(on: root)
        addFFKStone(on: root)
        addFFKSoil(on: root)
        addFFKCloth(on: root)
        addFFKBase(on: root)
        addFFKShadow(on: root)
        polishSoftBodyBrushBarnMossCrestMaterials(on: root)
    }

    private static func addFFKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFFKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBodyBrushBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFKStems(on root: SCNNode) {
        if root.childNode(withName: "htFFKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBodyBrushBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFFKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBodyBrushBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFFKBees(on root: SCNNode) {
        if root.childNode(withName: "htFFKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBodyBrushBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFKDew(on root: SCNNode) {
        if root.childNode(withName: "htFFKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBodyBrushBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFFKGrass(on root: SCNNode) {
        if root.childNode(withName: "htFFKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBodyBrushBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFFKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFFKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBodyBrushBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFKStone(on root: SCNNode) {
        if root.childNode(withName: "htFFKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBodyBrushBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFKSoil(on root: SCNNode) {
        if root.childNode(withName: "htFFKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBodyBrushBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFKCloth(on root: SCNNode) {
        if root.childNode(withName: "htFFKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBodyBrushBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFKBase(on root: SCNNode) {
        if root.childNode(withName: "htFFKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBodyBrushBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFKShadow(on root: SCNNode) {
        if root.childNode(withName: "htFFKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBodyBrushBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBodyBrushBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
