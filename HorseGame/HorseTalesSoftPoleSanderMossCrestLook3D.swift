import SceneKit
import UIKit

/// Soft HT SoftPoleSanderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPoleSanderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDIYBlooms(on: root)
        addDIYStems(on: root)
        addDIYLeaves(on: root)
        addDIYBees(on: root)
        addDIYDew(on: root)
        addDIYGrass(on: root)
        addDIYButterfly(on: root)
        addDIYStone(on: root)
        addDIYSoil(on: root)
        addDIYCloth(on: root)
        addDIYBase(on: root)
        addDIYShadow(on: root)
        polishSoftPoleSanderMossCrestMaterials(on: root)
    }

    private static func addDIYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDIYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIYBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPoleSanderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIYStems(on root: SCNNode) {
        if root.childNode(withName: "htDIYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIYStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPoleSanderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDIYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIYLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPoleSanderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDIYBees(on root: SCNNode) {
        if root.childNode(withName: "htDIYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIYBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPoleSanderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIYDew(on root: SCNNode) {
        if root.childNode(withName: "htDIYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIYDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPoleSanderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDIYGrass(on root: SCNNode) {
        if root.childNode(withName: "htDIYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIYGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPoleSanderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDIYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDIYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIYButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPoleSanderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIYStone(on root: SCNNode) {
        if root.childNode(withName: "htDIYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIYStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPoleSanderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIYSoil(on root: SCNNode) {
        if root.childNode(withName: "htDIYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIYSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPoleSanderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIYCloth(on root: SCNNode) {
        if root.childNode(withName: "htDIYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIYCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPoleSanderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIYBase(on root: SCNNode) {
        if root.childNode(withName: "htDIYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIYBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPoleSanderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIYShadow(on root: SCNNode) {
        if root.childNode(withName: "htDIYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIYShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPoleSanderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPoleSanderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
