import SceneKit
import UIKit

/// Soft HT SoftBogGardenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBogGardenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAQYBlooms(on: root)
        addAQYStems(on: root)
        addAQYLeaves(on: root)
        addAQYBees(on: root)
        addAQYDew(on: root)
        addAQYGrass(on: root)
        addAQYButterfly(on: root)
        addAQYStone(on: root)
        addAQYSoil(on: root)
        addAQYCloth(on: root)
        addAQYBase(on: root)
        addAQYShadow(on: root)
        polishSoftBogGardenMossCrestMaterials(on: root)
    }

    private static func addAQYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAQYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQYBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBogGardenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQYStems(on root: SCNNode) {
        if root.childNode(withName: "htAQYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQYStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBogGardenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAQYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQYLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBogGardenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAQYBees(on root: SCNNode) {
        if root.childNode(withName: "htAQYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQYBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBogGardenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQYDew(on root: SCNNode) {
        if root.childNode(withName: "htAQYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQYDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBogGardenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAQYGrass(on root: SCNNode) {
        if root.childNode(withName: "htAQYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQYGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBogGardenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAQYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAQYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQYButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBogGardenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQYStone(on root: SCNNode) {
        if root.childNode(withName: "htAQYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQYStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBogGardenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQYSoil(on root: SCNNode) {
        if root.childNode(withName: "htAQYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQYSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBogGardenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQYCloth(on root: SCNNode) {
        if root.childNode(withName: "htAQYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQYCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBogGardenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQYBase(on root: SCNNode) {
        if root.childNode(withName: "htAQYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQYBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBogGardenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQYShadow(on root: SCNNode) {
        if root.childNode(withName: "htAQYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQYShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBogGardenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBogGardenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
