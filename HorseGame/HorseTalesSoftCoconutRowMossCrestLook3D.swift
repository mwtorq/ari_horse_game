import SceneKit
import UIKit

/// Soft HT SoftCoconutRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoconutRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAMYBlooms(on: root)
        addAMYStems(on: root)
        addAMYLeaves(on: root)
        addAMYBees(on: root)
        addAMYDew(on: root)
        addAMYGrass(on: root)
        addAMYButterfly(on: root)
        addAMYStone(on: root)
        addAMYSoil(on: root)
        addAMYCloth(on: root)
        addAMYBase(on: root)
        addAMYShadow(on: root)
        polishSoftCoconutRowMossCrestMaterials(on: root)
    }

    private static func addAMYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAMYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMYBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoconutRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMYStems(on root: SCNNode) {
        if root.childNode(withName: "htAMYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMYStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoconutRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAMYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMYLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoconutRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAMYBees(on root: SCNNode) {
        if root.childNode(withName: "htAMYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMYBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoconutRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMYDew(on root: SCNNode) {
        if root.childNode(withName: "htAMYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMYDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoconutRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAMYGrass(on root: SCNNode) {
        if root.childNode(withName: "htAMYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMYGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoconutRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAMYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAMYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMYButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoconutRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMYStone(on root: SCNNode) {
        if root.childNode(withName: "htAMYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMYStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoconutRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMYSoil(on root: SCNNode) {
        if root.childNode(withName: "htAMYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMYSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCoconutRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMYCloth(on root: SCNNode) {
        if root.childNode(withName: "htAMYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMYCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCoconutRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMYBase(on root: SCNNode) {
        if root.childNode(withName: "htAMYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMYBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCoconutRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMYShadow(on root: SCNNode) {
        if root.childNode(withName: "htAMYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMYShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCoconutRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoconutRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
