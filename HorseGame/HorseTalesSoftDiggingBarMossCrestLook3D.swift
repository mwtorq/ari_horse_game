import SceneKit
import UIKit

/// Soft HT SoftDiggingBarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiggingBarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDKYBlooms(on: root)
        addDKYStems(on: root)
        addDKYLeaves(on: root)
        addDKYBees(on: root)
        addDKYDew(on: root)
        addDKYGrass(on: root)
        addDKYButterfly(on: root)
        addDKYStone(on: root)
        addDKYSoil(on: root)
        addDKYCloth(on: root)
        addDKYBase(on: root)
        addDKYShadow(on: root)
        polishSoftDiggingBarMossCrestMaterials(on: root)
    }

    private static func addDKYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDKYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiggingBarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKYStems(on root: SCNNode) {
        if root.childNode(withName: "htDKYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiggingBarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDKYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiggingBarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDKYBees(on root: SCNNode) {
        if root.childNode(withName: "htDKYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiggingBarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKYDew(on root: SCNNode) {
        if root.childNode(withName: "htDKYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiggingBarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDKYGrass(on root: SCNNode) {
        if root.childNode(withName: "htDKYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiggingBarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDKYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDKYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiggingBarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKYStone(on root: SCNNode) {
        if root.childNode(withName: "htDKYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiggingBarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKYSoil(on root: SCNNode) {
        if root.childNode(withName: "htDKYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDiggingBarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKYCloth(on root: SCNNode) {
        if root.childNode(withName: "htDKYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDiggingBarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKYBase(on root: SCNNode) {
        if root.childNode(withName: "htDKYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDiggingBarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKYShadow(on root: SCNNode) {
        if root.childNode(withName: "htDKYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDiggingBarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiggingBarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
