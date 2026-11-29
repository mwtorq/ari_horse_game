import SceneKit
import UIKit

/// Soft HT SoftFullCheekRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFullCheekRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGLNBlooms(on: root)
        addGLNStems(on: root)
        addGLNLeaves(on: root)
        addGLNBees(on: root)
        addGLNDew(on: root)
        addGLNGrass(on: root)
        addGLNButterfly(on: root)
        addGLNStone(on: root)
        addGLNSoil(on: root)
        addGLNCloth(on: root)
        addGLNBase(on: root)
        addGLNShadow(on: root)
        polishSoftFullCheekRaceMossCrestMaterials(on: root)
    }

    private static func addGLNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGLNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLNBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFullCheekRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLNStems(on root: SCNNode) {
        if root.childNode(withName: "htGLNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLNStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFullCheekRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGLNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLNLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFullCheekRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGLNBees(on root: SCNNode) {
        if root.childNode(withName: "htGLNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLNBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFullCheekRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLNDew(on root: SCNNode) {
        if root.childNode(withName: "htGLNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLNDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFullCheekRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGLNGrass(on root: SCNNode) {
        if root.childNode(withName: "htGLNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLNGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFullCheekRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGLNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGLNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLNButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFullCheekRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLNStone(on root: SCNNode) {
        if root.childNode(withName: "htGLNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLNStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFullCheekRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLNSoil(on root: SCNNode) {
        if root.childNode(withName: "htGLNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLNSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFullCheekRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLNCloth(on root: SCNNode) {
        if root.childNode(withName: "htGLNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLNCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFullCheekRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLNBase(on root: SCNNode) {
        if root.childNode(withName: "htGLNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLNBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFullCheekRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLNShadow(on root: SCNNode) {
        if root.childNode(withName: "htGLNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLNShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFullCheekRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFullCheekRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
