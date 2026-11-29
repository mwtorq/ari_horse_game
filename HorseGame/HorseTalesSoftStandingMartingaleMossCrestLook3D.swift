import SceneKit
import UIKit

/// Soft HT SoftStandingMartingaleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStandingMartingaleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAVYBlooms(on: root)
        addAVYStems(on: root)
        addAVYLeaves(on: root)
        addAVYBees(on: root)
        addAVYDew(on: root)
        addAVYGrass(on: root)
        addAVYButterfly(on: root)
        addAVYStone(on: root)
        addAVYSoil(on: root)
        addAVYCloth(on: root)
        addAVYBase(on: root)
        addAVYShadow(on: root)
        polishSoftStandingMartingaleMossCrestMaterials(on: root)
    }

    private static func addAVYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAVYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStandingMartingaleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVYStems(on root: SCNNode) {
        if root.childNode(withName: "htAVYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStandingMartingaleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAVYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStandingMartingaleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAVYBees(on root: SCNNode) {
        if root.childNode(withName: "htAVYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStandingMartingaleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVYDew(on root: SCNNode) {
        if root.childNode(withName: "htAVYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStandingMartingaleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAVYGrass(on root: SCNNode) {
        if root.childNode(withName: "htAVYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStandingMartingaleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAVYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAVYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStandingMartingaleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVYStone(on root: SCNNode) {
        if root.childNode(withName: "htAVYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStandingMartingaleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVYSoil(on root: SCNNode) {
        if root.childNode(withName: "htAVYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStandingMartingaleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVYCloth(on root: SCNNode) {
        if root.childNode(withName: "htAVYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStandingMartingaleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVYBase(on root: SCNNode) {
        if root.childNode(withName: "htAVYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStandingMartingaleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVYShadow(on root: SCNNode) {
        if root.childNode(withName: "htAVYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStandingMartingaleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStandingMartingaleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
