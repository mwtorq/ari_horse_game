import SceneKit
import UIKit

/// Soft HT SoftPathRushCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPathRushCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCggBlooms(on: root)
        addCggStems(on: root)
        addCggLeaves(on: root)
        addCggBees(on: root)
        addCggDew(on: root)
        addCggGrass(on: root)
        addCggButterfly(on: root)
        addCggStone(on: root)
        addCggSoil(on: root)
        addCggCloth(on: root)
        addCggBase(on: root)
        addCggShadow(on: root)
        polishSoftPathRushCrestMaterials(on: root)
    }

    private static func addCggBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCggBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCggBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPathRushCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCggStems(on root: SCNNode) {
        if root.childNode(withName: "htCggStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCggStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPathRushCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCggLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCggLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCggLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPathRushCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCggBees(on root: SCNNode) {
        if root.childNode(withName: "htCggBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCggBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPathRushCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCggDew(on root: SCNNode) {
        if root.childNode(withName: "htCggDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCggDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPathRushCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCggGrass(on root: SCNNode) {
        if root.childNode(withName: "htCggGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCggGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPathRushCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCggButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCggButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCggButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPathRushCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCggStone(on root: SCNNode) {
        if root.childNode(withName: "htCggStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCggStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPathRushCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCggSoil(on root: SCNNode) {
        if root.childNode(withName: "htCggSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCggSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPathRushCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCggCloth(on root: SCNNode) {
        if root.childNode(withName: "htCggCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCggCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPathRushCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCggBase(on root: SCNNode) {
        if root.childNode(withName: "htCggBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCggBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPathRushCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCggShadow(on root: SCNNode) {
        if root.childNode(withName: "htCggShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCggShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPathRushCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPathRushCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
