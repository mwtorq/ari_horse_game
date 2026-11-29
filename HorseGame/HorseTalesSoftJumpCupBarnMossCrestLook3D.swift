import SceneKit
import UIKit

/// Soft HT SoftJumpCupBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpCupBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFMBBlooms(on: root)
        addFMBStems(on: root)
        addFMBLeaves(on: root)
        addFMBBees(on: root)
        addFMBDew(on: root)
        addFMBGrass(on: root)
        addFMBButterfly(on: root)
        addFMBStone(on: root)
        addFMBSoil(on: root)
        addFMBCloth(on: root)
        addFMBBase(on: root)
        addFMBShadow(on: root)
        polishSoftJumpCupBarnMossCrestMaterials(on: root)
    }

    private static func addFMBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFMBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpCupBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMBStems(on root: SCNNode) {
        if root.childNode(withName: "htFMBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpCupBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFMBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpCupBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFMBBees(on root: SCNNode) {
        if root.childNode(withName: "htFMBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpCupBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMBDew(on root: SCNNode) {
        if root.childNode(withName: "htFMBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpCupBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFMBGrass(on root: SCNNode) {
        if root.childNode(withName: "htFMBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpCupBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFMBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFMBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpCupBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMBStone(on root: SCNNode) {
        if root.childNode(withName: "htFMBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpCupBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMBSoil(on root: SCNNode) {
        if root.childNode(withName: "htFMBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJumpCupBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMBCloth(on root: SCNNode) {
        if root.childNode(withName: "htFMBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJumpCupBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMBBase(on root: SCNNode) {
        if root.childNode(withName: "htFMBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJumpCupBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMBShadow(on root: SCNNode) {
        if root.childNode(withName: "htFMBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJumpCupBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpCupBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
