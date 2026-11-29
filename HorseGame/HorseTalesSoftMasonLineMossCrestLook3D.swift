import SceneKit
import UIKit

/// Soft HT SoftMasonLineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMasonLineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDAABlooms(on: root)
        addDAAStems(on: root)
        addDAALeaves(on: root)
        addDAABees(on: root)
        addDAADew(on: root)
        addDAAGrass(on: root)
        addDAAButterfly(on: root)
        addDAAStone(on: root)
        addDAASoil(on: root)
        addDAACloth(on: root)
        addDAABase(on: root)
        addDAAShadow(on: root)
        polishSoftMasonLineMossCrestMaterials(on: root)
    }

    private static func addDAABlooms(on root: SCNNode) {
        if root.childNode(withName: "htDAABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAABlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMasonLineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAAStems(on root: SCNNode) {
        if root.childNode(withName: "htDAAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAAStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMasonLineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAALeaves(on root: SCNNode) {
        if root.childNode(withName: "htDAALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAALeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMasonLineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDAABees(on root: SCNNode) {
        if root.childNode(withName: "htDAABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAABees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMasonLineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAADew(on root: SCNNode) {
        if root.childNode(withName: "htDAADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAADew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMasonLineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDAAGrass(on root: SCNNode) {
        if root.childNode(withName: "htDAAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAAGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMasonLineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDAAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDAAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAAButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMasonLineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAAStone(on root: SCNNode) {
        if root.childNode(withName: "htDAAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAAStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMasonLineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAASoil(on root: SCNNode) {
        if root.childNode(withName: "htDAASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAASoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMasonLineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAACloth(on root: SCNNode) {
        if root.childNode(withName: "htDAACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAACloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMasonLineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAABase(on root: SCNNode) {
        if root.childNode(withName: "htDAABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAABase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMasonLineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAAShadow(on root: SCNNode) {
        if root.childNode(withName: "htDAAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAAShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMasonLineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMasonLineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
