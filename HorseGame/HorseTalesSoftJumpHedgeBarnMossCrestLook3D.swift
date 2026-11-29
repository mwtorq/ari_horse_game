import SceneKit
import UIKit

/// Soft HT SoftJumpHedgeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpHedgeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHENBlooms(on: root)
        addHENStems(on: root)
        addHENLeaves(on: root)
        addHENBees(on: root)
        addHENDew(on: root)
        addHENGrass(on: root)
        addHENButterfly(on: root)
        addHENStone(on: root)
        addHENSoil(on: root)
        addHENCloth(on: root)
        addHENBase(on: root)
        addHENShadow(on: root)
        polishSoftJumpHedgeBarnMossCrestMaterials(on: root)
    }

    private static func addHENBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHENBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHENBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpHedgeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHENStems(on root: SCNNode) {
        if root.childNode(withName: "htHENStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHENStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpHedgeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHENLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHENLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHENLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpHedgeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHENBees(on root: SCNNode) {
        if root.childNode(withName: "htHENBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHENBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpHedgeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHENDew(on root: SCNNode) {
        if root.childNode(withName: "htHENDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHENDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpHedgeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHENGrass(on root: SCNNode) {
        if root.childNode(withName: "htHENGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHENGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpHedgeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHENButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHENButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHENButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpHedgeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHENStone(on root: SCNNode) {
        if root.childNode(withName: "htHENStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHENStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpHedgeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHENSoil(on root: SCNNode) {
        if root.childNode(withName: "htHENSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHENSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softJumpHedgeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHENCloth(on root: SCNNode) {
        if root.childNode(withName: "htHENCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHENCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softJumpHedgeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHENBase(on root: SCNNode) {
        if root.childNode(withName: "htHENBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHENBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softJumpHedgeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHENShadow(on root: SCNNode) {
        if root.childNode(withName: "htHENShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHENShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softJumpHedgeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpHedgeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
