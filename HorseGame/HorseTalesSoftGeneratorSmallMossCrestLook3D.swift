import SceneKit
import UIKit

/// Soft HT SoftGeneratorSmallMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGeneratorSmallMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFVYBlooms(on: root)
        addFVYStems(on: root)
        addFVYLeaves(on: root)
        addFVYBees(on: root)
        addFVYDew(on: root)
        addFVYGrass(on: root)
        addFVYButterfly(on: root)
        addFVYStone(on: root)
        addFVYSoil(on: root)
        addFVYCloth(on: root)
        addFVYBase(on: root)
        addFVYShadow(on: root)
        polishSoftGeneratorSmallMossCrestMaterials(on: root)
    }

    private static func addFVYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFVYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGeneratorSmallMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVYStems(on root: SCNNode) {
        if root.childNode(withName: "htFVYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGeneratorSmallMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFVYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGeneratorSmallMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFVYBees(on root: SCNNode) {
        if root.childNode(withName: "htFVYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGeneratorSmallMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVYDew(on root: SCNNode) {
        if root.childNode(withName: "htFVYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGeneratorSmallMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFVYGrass(on root: SCNNode) {
        if root.childNode(withName: "htFVYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGeneratorSmallMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFVYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFVYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGeneratorSmallMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVYStone(on root: SCNNode) {
        if root.childNode(withName: "htFVYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGeneratorSmallMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVYSoil(on root: SCNNode) {
        if root.childNode(withName: "htFVYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGeneratorSmallMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVYCloth(on root: SCNNode) {
        if root.childNode(withName: "htFVYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGeneratorSmallMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVYBase(on root: SCNNode) {
        if root.childNode(withName: "htFVYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGeneratorSmallMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVYShadow(on root: SCNNode) {
        if root.childNode(withName: "htFVYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGeneratorSmallMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGeneratorSmallMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
