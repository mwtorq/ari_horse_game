import SceneKit
import UIKit

/// Soft HT SoftFieldGuideRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFieldGuideRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDSYBlooms(on: root)
        addDSYStems(on: root)
        addDSYLeaves(on: root)
        addDSYBees(on: root)
        addDSYDew(on: root)
        addDSYGrass(on: root)
        addDSYButterfly(on: root)
        addDSYStone(on: root)
        addDSYSoil(on: root)
        addDSYCloth(on: root)
        addDSYBase(on: root)
        addDSYShadow(on: root)
        polishSoftFieldGuideRackMossCrestMaterials(on: root)
    }

    private static func addDSYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDSYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFieldGuideRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSYStems(on root: SCNNode) {
        if root.childNode(withName: "htDSYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFieldGuideRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDSYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFieldGuideRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDSYBees(on root: SCNNode) {
        if root.childNode(withName: "htDSYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFieldGuideRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSYDew(on root: SCNNode) {
        if root.childNode(withName: "htDSYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFieldGuideRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDSYGrass(on root: SCNNode) {
        if root.childNode(withName: "htDSYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFieldGuideRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDSYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDSYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFieldGuideRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSYStone(on root: SCNNode) {
        if root.childNode(withName: "htDSYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFieldGuideRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSYSoil(on root: SCNNode) {
        if root.childNode(withName: "htDSYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFieldGuideRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSYCloth(on root: SCNNode) {
        if root.childNode(withName: "htDSYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFieldGuideRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSYBase(on root: SCNNode) {
        if root.childNode(withName: "htDSYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFieldGuideRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSYShadow(on root: SCNNode) {
        if root.childNode(withName: "htDSYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFieldGuideRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFieldGuideRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
