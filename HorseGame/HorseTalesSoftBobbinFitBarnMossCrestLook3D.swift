import SceneKit
import UIKit

/// Soft HT SoftBobbinFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobbinFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKDYBlooms(on: root)
        addKDYStems(on: root)
        addKDYLeaves(on: root)
        addKDYBees(on: root)
        addKDYDew(on: root)
        addKDYGrass(on: root)
        addKDYButterfly(on: root)
        addKDYStone(on: root)
        addKDYSoil(on: root)
        addKDYCloth(on: root)
        addKDYBase(on: root)
        addKDYShadow(on: root)
        polishSoftBobbinFitBarnMossCrestMaterials(on: root)
    }

    private static func addKDYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKDYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobbinFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDYStems(on root: SCNNode) {
        if root.childNode(withName: "htKDYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobbinFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKDYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobbinFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKDYBees(on root: SCNNode) {
        if root.childNode(withName: "htKDYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobbinFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDYDew(on root: SCNNode) {
        if root.childNode(withName: "htKDYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobbinFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKDYGrass(on root: SCNNode) {
        if root.childNode(withName: "htKDYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobbinFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKDYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKDYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobbinFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDYStone(on root: SCNNode) {
        if root.childNode(withName: "htKDYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobbinFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDYSoil(on root: SCNNode) {
        if root.childNode(withName: "htKDYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBobbinFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDYCloth(on root: SCNNode) {
        if root.childNode(withName: "htKDYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBobbinFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDYBase(on root: SCNNode) {
        if root.childNode(withName: "htKDYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBobbinFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDYShadow(on root: SCNNode) {
        if root.childNode(withName: "htKDYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBobbinFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobbinFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
