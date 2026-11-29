import SceneKit
import UIKit

/// Soft HT SoftLambsquartersRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLambsquartersRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAHYBlooms(on: root)
        addAHYStems(on: root)
        addAHYLeaves(on: root)
        addAHYBees(on: root)
        addAHYDew(on: root)
        addAHYGrass(on: root)
        addAHYButterfly(on: root)
        addAHYStone(on: root)
        addAHYSoil(on: root)
        addAHYCloth(on: root)
        addAHYBase(on: root)
        addAHYShadow(on: root)
        polishSoftLambsquartersRowMossCrestMaterials(on: root)
    }

    private static func addAHYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAHYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLambsquartersRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHYStems(on root: SCNNode) {
        if root.childNode(withName: "htAHYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLambsquartersRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAHYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLambsquartersRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAHYBees(on root: SCNNode) {
        if root.childNode(withName: "htAHYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLambsquartersRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHYDew(on root: SCNNode) {
        if root.childNode(withName: "htAHYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLambsquartersRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAHYGrass(on root: SCNNode) {
        if root.childNode(withName: "htAHYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLambsquartersRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAHYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAHYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLambsquartersRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHYStone(on root: SCNNode) {
        if root.childNode(withName: "htAHYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLambsquartersRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHYSoil(on root: SCNNode) {
        if root.childNode(withName: "htAHYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLambsquartersRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHYCloth(on root: SCNNode) {
        if root.childNode(withName: "htAHYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLambsquartersRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHYBase(on root: SCNNode) {
        if root.childNode(withName: "htAHYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLambsquartersRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHYShadow(on root: SCNNode) {
        if root.childNode(withName: "htAHYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLambsquartersRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLambsquartersRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
