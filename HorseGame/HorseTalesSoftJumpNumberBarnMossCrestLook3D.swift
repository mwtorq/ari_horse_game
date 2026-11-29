import SceneKit
import UIKit

/// Soft HT SoftJumpNumberBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpNumberBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHEOBlooms(on: root)
        addHEOStems(on: root)
        addHEOLeaves(on: root)
        addHEOBees(on: root)
        addHEODew(on: root)
        addHEOGrass(on: root)
        addHEOButterfly(on: root)
        addHEOStone(on: root)
        addHEOSoil(on: root)
        addHEOCloth(on: root)
        addHEOBase(on: root)
        addHEOShadow(on: root)
        polishSoftJumpNumberBarnMossCrestMaterials(on: root)
    }

    private static func addHEOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHEOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpNumberBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEOStems(on root: SCNNode) {
        if root.childNode(withName: "htHEOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpNumberBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHEOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpNumberBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHEOBees(on root: SCNNode) {
        if root.childNode(withName: "htHEOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpNumberBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEODew(on root: SCNNode) {
        if root.childNode(withName: "htHEODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpNumberBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHEOGrass(on root: SCNNode) {
        if root.childNode(withName: "htHEOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpNumberBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHEOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHEOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpNumberBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEOStone(on root: SCNNode) {
        if root.childNode(withName: "htHEOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpNumberBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEOSoil(on root: SCNNode) {
        if root.childNode(withName: "htHEOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJumpNumberBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEOCloth(on root: SCNNode) {
        if root.childNode(withName: "htHEOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJumpNumberBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEOBase(on root: SCNNode) {
        if root.childNode(withName: "htHEOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJumpNumberBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEOShadow(on root: SCNNode) {
        if root.childNode(withName: "htHEOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJumpNumberBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpNumberBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
