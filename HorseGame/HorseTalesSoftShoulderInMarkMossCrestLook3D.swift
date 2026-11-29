import SceneKit
import UIKit

/// Soft HT SoftShoulderInMarkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShoulderInMarkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFOYBlooms(on: root)
        addFOYStems(on: root)
        addFOYLeaves(on: root)
        addFOYBees(on: root)
        addFOYDew(on: root)
        addFOYGrass(on: root)
        addFOYButterfly(on: root)
        addFOYStone(on: root)
        addFOYSoil(on: root)
        addFOYCloth(on: root)
        addFOYBase(on: root)
        addFOYShadow(on: root)
        polishSoftShoulderInMarkMossCrestMaterials(on: root)
    }

    private static func addFOYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFOYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softShoulderInMarkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOYStems(on root: SCNNode) {
        if root.childNode(withName: "htFOYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softShoulderInMarkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFOYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softShoulderInMarkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFOYBees(on root: SCNNode) {
        if root.childNode(withName: "htFOYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softShoulderInMarkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOYDew(on root: SCNNode) {
        if root.childNode(withName: "htFOYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softShoulderInMarkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFOYGrass(on root: SCNNode) {
        if root.childNode(withName: "htFOYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softShoulderInMarkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFOYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFOYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softShoulderInMarkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOYStone(on root: SCNNode) {
        if root.childNode(withName: "htFOYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softShoulderInMarkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOYSoil(on root: SCNNode) {
        if root.childNode(withName: "htFOYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShoulderInMarkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOYCloth(on root: SCNNode) {
        if root.childNode(withName: "htFOYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShoulderInMarkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOYBase(on root: SCNNode) {
        if root.childNode(withName: "htFOYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShoulderInMarkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOYShadow(on root: SCNNode) {
        if root.childNode(withName: "htFOYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShoulderInMarkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShoulderInMarkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
