import SceneKit
import UIKit

/// Soft HT SoftPrizeTableBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPrizeTableBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGJEBlooms(on: root)
        addGJEStems(on: root)
        addGJELeaves(on: root)
        addGJEBees(on: root)
        addGJEDew(on: root)
        addGJEGrass(on: root)
        addGJEButterfly(on: root)
        addGJEStone(on: root)
        addGJESoil(on: root)
        addGJECloth(on: root)
        addGJEBase(on: root)
        addGJEShadow(on: root)
        polishSoftPrizeTableBarnMossCrestMaterials(on: root)
    }

    private static func addGJEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGJEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPrizeTableBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJEStems(on root: SCNNode) {
        if root.childNode(withName: "htGJEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPrizeTableBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJELeaves(on root: SCNNode) {
        if root.childNode(withName: "htGJELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPrizeTableBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGJEBees(on root: SCNNode) {
        if root.childNode(withName: "htGJEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPrizeTableBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJEDew(on root: SCNNode) {
        if root.childNode(withName: "htGJEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPrizeTableBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGJEGrass(on root: SCNNode) {
        if root.childNode(withName: "htGJEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPrizeTableBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGJEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGJEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPrizeTableBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJEStone(on root: SCNNode) {
        if root.childNode(withName: "htGJEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPrizeTableBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJESoil(on root: SCNNode) {
        if root.childNode(withName: "htGJESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPrizeTableBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJECloth(on root: SCNNode) {
        if root.childNode(withName: "htGJECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPrizeTableBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJEBase(on root: SCNNode) {
        if root.childNode(withName: "htGJEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPrizeTableBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJEShadow(on root: SCNNode) {
        if root.childNode(withName: "htGJEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPrizeTableBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPrizeTableBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
