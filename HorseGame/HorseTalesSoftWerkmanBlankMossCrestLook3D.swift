import SceneKit
import UIKit

/// Soft HT SoftWerkmanBlankMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWerkmanBlankMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCGYBlooms(on: root)
        addCGYStems(on: root)
        addCGYLeaves(on: root)
        addCGYBees(on: root)
        addCGYDew(on: root)
        addCGYGrass(on: root)
        addCGYButterfly(on: root)
        addCGYStone(on: root)
        addCGYSoil(on: root)
        addCGYCloth(on: root)
        addCGYBase(on: root)
        addCGYShadow(on: root)
        polishSoftWerkmanBlankMossCrestMaterials(on: root)
    }

    private static func addCGYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCGYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGYBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWerkmanBlankMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGYStems(on root: SCNNode) {
        if root.childNode(withName: "htCGYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGYStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWerkmanBlankMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCGYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGYLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWerkmanBlankMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCGYBees(on root: SCNNode) {
        if root.childNode(withName: "htCGYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGYBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWerkmanBlankMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGYDew(on root: SCNNode) {
        if root.childNode(withName: "htCGYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGYDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWerkmanBlankMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCGYGrass(on root: SCNNode) {
        if root.childNode(withName: "htCGYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGYGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWerkmanBlankMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCGYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCGYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGYButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWerkmanBlankMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGYStone(on root: SCNNode) {
        if root.childNode(withName: "htCGYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGYStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWerkmanBlankMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGYSoil(on root: SCNNode) {
        if root.childNode(withName: "htCGYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGYSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWerkmanBlankMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGYCloth(on root: SCNNode) {
        if root.childNode(withName: "htCGYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGYCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWerkmanBlankMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGYBase(on root: SCNNode) {
        if root.childNode(withName: "htCGYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGYBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWerkmanBlankMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGYShadow(on root: SCNNode) {
        if root.childNode(withName: "htCGYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGYShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWerkmanBlankMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWerkmanBlankMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
