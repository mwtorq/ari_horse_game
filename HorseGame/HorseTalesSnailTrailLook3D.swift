import SceneKit
import UIKit

/// Soft HT SnailTrail accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSnailTrailLook3D {

    static func applyAll(on root: SCNNode) {
        addSntBlooms(on: root)
        addSntStems(on: root)
        addSntLeaves(on: root)
        addSntBees(on: root)
        addSntDew(on: root)
        addSntGrass(on: root)
        addSntButterfly(on: root)
        addSntStone(on: root)
        addSntSoil(on: root)
        addSntCloth(on: root)
        addSntBase(on: root)
        addSntShadow(on: root)
        polishSnailTrailMaterials(on: root)
    }

    private static func addSntBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSntBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSntBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.snailTrailBloom(index: i)
            b.position = SCNVector3(p.x + 0.7 + Float(i % 4) * 0.12, 0.04, p.z + -0.45 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSntStems(on root: SCNNode) {
        if root.childNode(withName: "htSntStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSntStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.snailTrailStem(index: i)
            st.position = SCNVector3(p.x + 0.7 + Float(i % 4) * 0.12, 0.02, p.z + -0.45 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSntLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSntLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSntLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.snailTrailLeaf(index: i)
            l.position = SCNVector3(p.x + 0.6499999999999999 + Float(i) * 0.12, 0.07, p.z + -0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSntBees(on root: SCNNode) {
        if root.childNode(withName: "htSntBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSntBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.snailTrailBee(index: i)
            b.position = SCNVector3(p.x + 0.7999999999999999 + Float(i) * 0.12, 0.1, p.z + -0.35)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSntDew(on root: SCNNode) {
        if root.childNode(withName: "htSntDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSntDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.snailTrailDew(index: i)
            d.position = SCNVector3(p.x + 0.75 + Float(i) * 0.08, 0.03, p.z + -0.4)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSntGrass(on root: SCNNode) {
        if root.childNode(withName: "htSntGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSntGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.snailTrailGrass(index: i)
            g.position = SCNVector3(p.x + 0.6 + Float(i) * 0.1, 0.06, p.z + -0.55)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSntButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSntButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSntButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.snailTrailButterfly(index: i)
            b.position = SCNVector3(p.x + 0.85 + Float(i) * 0.2, 0.16, p.z + -0.30000000000000004)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSntStone(on root: SCNNode) {
        if root.childNode(withName: "htSntStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSntStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.snailTrailStone(index: i)
            st.position = SCNVector3(p.x + 0.5499999999999999 + Float(i) * 0.18, 0.05, p.z + -0.30000000000000004)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSntSoil(on root: SCNNode) {
        if root.childNode(withName: "htSntSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSntSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let so = GeometryKit3D.snailTrailSoil()
        so.position = SCNVector3(p.x + 0.85, 0.03, p.z + -0.4)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addSntCloth(on root: SCNNode) {
        if root.childNode(withName: "htSntCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSntCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.snailTrailCloth()
        c.position = SCNVector3(p.x + 0.85, 0.04, p.z + -0.4)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addSntBase(on root: SCNNode) {
        if root.childNode(withName: "htSntBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSntBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.snailTrailBase()
        b.position = SCNVector3(p.x + 0.85, 0.01, p.z + -0.4)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addSntShadow(on root: SCNNode) {
        if root.childNode(withName: "htSntShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSntShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.snailTrailShadow()
        sh.position = SCNVector3(p.x + 0.85, 0.005, p.z + -0.4)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishSnailTrailMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
