import SceneKit
import UIKit

/// Soft HT SoftCombinationWrenchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCombinationWrenchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCVZBlooms(on: root)
        addCVZStems(on: root)
        addCVZLeaves(on: root)
        addCVZBees(on: root)
        addCVZDew(on: root)
        addCVZGrass(on: root)
        addCVZButterfly(on: root)
        addCVZStone(on: root)
        addCVZSoil(on: root)
        addCVZCloth(on: root)
        addCVZBase(on: root)
        addCVZShadow(on: root)
        polishSoftCombinationWrenchMossCrestMaterials(on: root)
    }

    private static func addCVZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCVZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCombinationWrenchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVZStems(on root: SCNNode) {
        if root.childNode(withName: "htCVZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCombinationWrenchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCVZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCombinationWrenchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCVZBees(on root: SCNNode) {
        if root.childNode(withName: "htCVZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCombinationWrenchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVZDew(on root: SCNNode) {
        if root.childNode(withName: "htCVZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCombinationWrenchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCVZGrass(on root: SCNNode) {
        if root.childNode(withName: "htCVZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCombinationWrenchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCVZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCVZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCombinationWrenchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVZStone(on root: SCNNode) {
        if root.childNode(withName: "htCVZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCombinationWrenchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVZSoil(on root: SCNNode) {
        if root.childNode(withName: "htCVZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCombinationWrenchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVZCloth(on root: SCNNode) {
        if root.childNode(withName: "htCVZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCombinationWrenchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVZBase(on root: SCNNode) {
        if root.childNode(withName: "htCVZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCombinationWrenchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVZShadow(on root: SCNNode) {
        if root.childNode(withName: "htCVZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCombinationWrenchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCombinationWrenchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
