import SceneKit
import UIKit

/// Soft HT SoftTailBrushBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTailBrushBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFFYBlooms(on: root)
        addFFYStems(on: root)
        addFFYLeaves(on: root)
        addFFYBees(on: root)
        addFFYDew(on: root)
        addFFYGrass(on: root)
        addFFYButterfly(on: root)
        addFFYStone(on: root)
        addFFYSoil(on: root)
        addFFYCloth(on: root)
        addFFYBase(on: root)
        addFFYShadow(on: root)
        polishSoftTailBrushBarnMossCrestMaterials(on: root)
    }

    private static func addFFYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFFYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTailBrushBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFYStems(on root: SCNNode) {
        if root.childNode(withName: "htFFYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTailBrushBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFFYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTailBrushBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFFYBees(on root: SCNNode) {
        if root.childNode(withName: "htFFYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTailBrushBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFYDew(on root: SCNNode) {
        if root.childNode(withName: "htFFYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTailBrushBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFFYGrass(on root: SCNNode) {
        if root.childNode(withName: "htFFYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTailBrushBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFFYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFFYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTailBrushBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFYStone(on root: SCNNode) {
        if root.childNode(withName: "htFFYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTailBrushBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFYSoil(on root: SCNNode) {
        if root.childNode(withName: "htFFYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTailBrushBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFYCloth(on root: SCNNode) {
        if root.childNode(withName: "htFFYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTailBrushBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFYBase(on root: SCNNode) {
        if root.childNode(withName: "htFFYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTailBrushBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFYShadow(on root: SCNNode) {
        if root.childNode(withName: "htFFYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTailBrushBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTailBrushBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
