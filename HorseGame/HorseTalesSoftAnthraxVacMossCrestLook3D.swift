import SceneKit
import UIKit

/// Soft HT SoftAnthraxVacMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAnthraxVacMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCKYBlooms(on: root)
        addCKYStems(on: root)
        addCKYLeaves(on: root)
        addCKYBees(on: root)
        addCKYDew(on: root)
        addCKYGrass(on: root)
        addCKYButterfly(on: root)
        addCKYStone(on: root)
        addCKYSoil(on: root)
        addCKYCloth(on: root)
        addCKYBase(on: root)
        addCKYShadow(on: root)
        polishSoftAnthraxVacMossCrestMaterials(on: root)
    }

    private static func addCKYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCKYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKYBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softAnthraxVacMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKYStems(on root: SCNNode) {
        if root.childNode(withName: "htCKYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKYStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softAnthraxVacMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCKYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKYLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softAnthraxVacMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCKYBees(on root: SCNNode) {
        if root.childNode(withName: "htCKYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKYBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softAnthraxVacMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKYDew(on root: SCNNode) {
        if root.childNode(withName: "htCKYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKYDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softAnthraxVacMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCKYGrass(on root: SCNNode) {
        if root.childNode(withName: "htCKYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKYGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softAnthraxVacMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCKYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCKYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKYButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softAnthraxVacMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKYStone(on root: SCNNode) {
        if root.childNode(withName: "htCKYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKYStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softAnthraxVacMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKYSoil(on root: SCNNode) {
        if root.childNode(withName: "htCKYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKYSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAnthraxVacMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKYCloth(on root: SCNNode) {
        if root.childNode(withName: "htCKYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKYCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAnthraxVacMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKYBase(on root: SCNNode) {
        if root.childNode(withName: "htCKYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKYBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAnthraxVacMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKYShadow(on root: SCNNode) {
        if root.childNode(withName: "htCKYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKYShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAnthraxVacMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAnthraxVacMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
