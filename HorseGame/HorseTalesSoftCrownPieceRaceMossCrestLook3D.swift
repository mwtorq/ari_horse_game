import SceneKit
import UIKit

/// Soft HT SoftCrownPieceRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrownPieceRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGLXBlooms(on: root)
        addGLXStems(on: root)
        addGLXLeaves(on: root)
        addGLXBees(on: root)
        addGLXDew(on: root)
        addGLXGrass(on: root)
        addGLXButterfly(on: root)
        addGLXStone(on: root)
        addGLXSoil(on: root)
        addGLXCloth(on: root)
        addGLXBase(on: root)
        addGLXShadow(on: root)
        polishSoftCrownPieceRaceMossCrestMaterials(on: root)
    }

    private static func addGLXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGLXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLXBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrownPieceRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLXStems(on root: SCNNode) {
        if root.childNode(withName: "htGLXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLXStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrownPieceRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGLXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLXLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrownPieceRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGLXBees(on root: SCNNode) {
        if root.childNode(withName: "htGLXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLXBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrownPieceRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLXDew(on root: SCNNode) {
        if root.childNode(withName: "htGLXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLXDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrownPieceRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGLXGrass(on root: SCNNode) {
        if root.childNode(withName: "htGLXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLXGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrownPieceRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGLXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGLXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLXButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrownPieceRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLXStone(on root: SCNNode) {
        if root.childNode(withName: "htGLXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLXStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrownPieceRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLXSoil(on root: SCNNode) {
        if root.childNode(withName: "htGLXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLXSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrownPieceRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLXCloth(on root: SCNNode) {
        if root.childNode(withName: "htGLXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLXCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrownPieceRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLXBase(on root: SCNNode) {
        if root.childNode(withName: "htGLXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLXBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrownPieceRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLXShadow(on root: SCNNode) {
        if root.childNode(withName: "htGLXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLXShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrownPieceRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrownPieceRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
