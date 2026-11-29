import SceneKit
import UIKit

/// Soft HT SoftValanceRodMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftValanceRodMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDZYBlooms(on: root)
        addDZYStems(on: root)
        addDZYLeaves(on: root)
        addDZYBees(on: root)
        addDZYDew(on: root)
        addDZYGrass(on: root)
        addDZYButterfly(on: root)
        addDZYStone(on: root)
        addDZYSoil(on: root)
        addDZYCloth(on: root)
        addDZYBase(on: root)
        addDZYShadow(on: root)
        polishSoftValanceRodMossCrestMaterials(on: root)
    }

    private static func addDZYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDZYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softValanceRodMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZYStems(on root: SCNNode) {
        if root.childNode(withName: "htDZYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softValanceRodMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDZYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softValanceRodMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDZYBees(on root: SCNNode) {
        if root.childNode(withName: "htDZYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softValanceRodMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZYDew(on root: SCNNode) {
        if root.childNode(withName: "htDZYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softValanceRodMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDZYGrass(on root: SCNNode) {
        if root.childNode(withName: "htDZYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softValanceRodMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDZYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDZYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softValanceRodMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZYStone(on root: SCNNode) {
        if root.childNode(withName: "htDZYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softValanceRodMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZYSoil(on root: SCNNode) {
        if root.childNode(withName: "htDZYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softValanceRodMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZYCloth(on root: SCNNode) {
        if root.childNode(withName: "htDZYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softValanceRodMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZYBase(on root: SCNNode) {
        if root.childNode(withName: "htDZYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softValanceRodMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZYShadow(on root: SCNNode) {
        if root.childNode(withName: "htDZYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softValanceRodMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftValanceRodMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
