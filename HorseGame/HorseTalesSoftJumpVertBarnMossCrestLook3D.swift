import SceneKit
import UIKit

/// Soft HT SoftJumpVertBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpVertBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHEFBlooms(on: root)
        addHEFStems(on: root)
        addHEFLeaves(on: root)
        addHEFBees(on: root)
        addHEFDew(on: root)
        addHEFGrass(on: root)
        addHEFButterfly(on: root)
        addHEFStone(on: root)
        addHEFSoil(on: root)
        addHEFCloth(on: root)
        addHEFBase(on: root)
        addHEFShadow(on: root)
        polishSoftJumpVertBarnMossCrestMaterials(on: root)
    }

    private static func addHEFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHEFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpVertBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEFStems(on root: SCNNode) {
        if root.childNode(withName: "htHEFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpVertBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHEFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpVertBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHEFBees(on root: SCNNode) {
        if root.childNode(withName: "htHEFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpVertBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEFDew(on root: SCNNode) {
        if root.childNode(withName: "htHEFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpVertBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHEFGrass(on root: SCNNode) {
        if root.childNode(withName: "htHEFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpVertBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHEFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHEFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpVertBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEFStone(on root: SCNNode) {
        if root.childNode(withName: "htHEFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpVertBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEFSoil(on root: SCNNode) {
        if root.childNode(withName: "htHEFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJumpVertBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEFCloth(on root: SCNNode) {
        if root.childNode(withName: "htHEFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJumpVertBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEFBase(on root: SCNNode) {
        if root.childNode(withName: "htHEFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJumpVertBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEFShadow(on root: SCNNode) {
        if root.childNode(withName: "htHEFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJumpVertBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpVertBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
