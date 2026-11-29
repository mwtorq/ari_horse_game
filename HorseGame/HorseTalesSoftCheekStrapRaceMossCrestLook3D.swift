import SceneKit
import UIKit

/// Soft HT SoftCheekStrapRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCheekStrapRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGLYBlooms(on: root)
        addGLYStems(on: root)
        addGLYLeaves(on: root)
        addGLYBees(on: root)
        addGLYDew(on: root)
        addGLYGrass(on: root)
        addGLYButterfly(on: root)
        addGLYStone(on: root)
        addGLYSoil(on: root)
        addGLYCloth(on: root)
        addGLYBase(on: root)
        addGLYShadow(on: root)
        polishSoftCheekStrapRaceMossCrestMaterials(on: root)
    }

    private static func addGLYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGLYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCheekStrapRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLYStems(on root: SCNNode) {
        if root.childNode(withName: "htGLYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCheekStrapRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGLYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCheekStrapRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGLYBees(on root: SCNNode) {
        if root.childNode(withName: "htGLYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCheekStrapRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLYDew(on root: SCNNode) {
        if root.childNode(withName: "htGLYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCheekStrapRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGLYGrass(on root: SCNNode) {
        if root.childNode(withName: "htGLYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCheekStrapRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGLYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGLYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCheekStrapRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLYStone(on root: SCNNode) {
        if root.childNode(withName: "htGLYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCheekStrapRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLYSoil(on root: SCNNode) {
        if root.childNode(withName: "htGLYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCheekStrapRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLYCloth(on root: SCNNode) {
        if root.childNode(withName: "htGLYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCheekStrapRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLYBase(on root: SCNNode) {
        if root.childNode(withName: "htGLYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCheekStrapRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLYShadow(on root: SCNNode) {
        if root.childNode(withName: "htGLYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCheekStrapRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCheekStrapRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
