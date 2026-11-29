import SceneKit
import UIKit

/// Soft HT SoftLungingRingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLungingRingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addASYBlooms(on: root)
        addASYStems(on: root)
        addASYLeaves(on: root)
        addASYBees(on: root)
        addASYDew(on: root)
        addASYGrass(on: root)
        addASYButterfly(on: root)
        addASYStone(on: root)
        addASYSoil(on: root)
        addASYCloth(on: root)
        addASYBase(on: root)
        addASYShadow(on: root)
        polishSoftLungingRingMossCrestMaterials(on: root)
    }

    private static func addASYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htASYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASYBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLungingRingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASYStems(on root: SCNNode) {
        if root.childNode(withName: "htASYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASYStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLungingRingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htASYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASYLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLungingRingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addASYBees(on root: SCNNode) {
        if root.childNode(withName: "htASYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASYBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLungingRingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASYDew(on root: SCNNode) {
        if root.childNode(withName: "htASYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASYDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLungingRingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addASYGrass(on root: SCNNode) {
        if root.childNode(withName: "htASYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASYGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLungingRingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addASYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htASYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASYButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLungingRingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASYStone(on root: SCNNode) {
        if root.childNode(withName: "htASYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASYStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLungingRingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASYSoil(on root: SCNNode) {
        if root.childNode(withName: "htASYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASYSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLungingRingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASYCloth(on root: SCNNode) {
        if root.childNode(withName: "htASYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASYCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLungingRingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASYBase(on root: SCNNode) {
        if root.childNode(withName: "htASYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASYBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLungingRingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASYShadow(on root: SCNNode) {
        if root.childNode(withName: "htASYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASYShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLungingRingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLungingRingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
