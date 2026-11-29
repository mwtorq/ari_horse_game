import SceneKit
import UIKit

/// Soft HT SoftEinkornRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEinkornRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addADYBlooms(on: root)
        addADYStems(on: root)
        addADYLeaves(on: root)
        addADYBees(on: root)
        addADYDew(on: root)
        addADYGrass(on: root)
        addADYButterfly(on: root)
        addADYStone(on: root)
        addADYSoil(on: root)
        addADYCloth(on: root)
        addADYBase(on: root)
        addADYShadow(on: root)
        polishSoftEinkornRowMossCrestMaterials(on: root)
    }

    private static func addADYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htADYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softEinkornRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADYStems(on root: SCNNode) {
        if root.childNode(withName: "htADYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softEinkornRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htADYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softEinkornRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addADYBees(on root: SCNNode) {
        if root.childNode(withName: "htADYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softEinkornRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADYDew(on root: SCNNode) {
        if root.childNode(withName: "htADYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softEinkornRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addADYGrass(on root: SCNNode) {
        if root.childNode(withName: "htADYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softEinkornRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addADYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htADYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softEinkornRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADYStone(on root: SCNNode) {
        if root.childNode(withName: "htADYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softEinkornRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADYSoil(on root: SCNNode) {
        if root.childNode(withName: "htADYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEinkornRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADYCloth(on root: SCNNode) {
        if root.childNode(withName: "htADYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEinkornRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADYBase(on root: SCNNode) {
        if root.childNode(withName: "htADYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEinkornRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADYShadow(on root: SCNNode) {
        if root.childNode(withName: "htADYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEinkornRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEinkornRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
