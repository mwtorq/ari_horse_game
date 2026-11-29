import SceneKit
import UIKit

/// Soft HT SoftTitaniumPlateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTitaniumPlateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCGABlooms(on: root)
        addCGAStems(on: root)
        addCGALeaves(on: root)
        addCGABees(on: root)
        addCGADew(on: root)
        addCGAGrass(on: root)
        addCGAButterfly(on: root)
        addCGAStone(on: root)
        addCGASoil(on: root)
        addCGACloth(on: root)
        addCGABase(on: root)
        addCGAShadow(on: root)
        polishSoftTitaniumPlateMossCrestMaterials(on: root)
    }

    private static func addCGABlooms(on root: SCNNode) {
        if root.childNode(withName: "htCGABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGABlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTitaniumPlateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGAStems(on root: SCNNode) {
        if root.childNode(withName: "htCGAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGAStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTitaniumPlateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGALeaves(on root: SCNNode) {
        if root.childNode(withName: "htCGALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGALeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTitaniumPlateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCGABees(on root: SCNNode) {
        if root.childNode(withName: "htCGABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGABees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTitaniumPlateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGADew(on root: SCNNode) {
        if root.childNode(withName: "htCGADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGADew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTitaniumPlateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCGAGrass(on root: SCNNode) {
        if root.childNode(withName: "htCGAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGAGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTitaniumPlateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCGAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCGAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGAButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTitaniumPlateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGAStone(on root: SCNNode) {
        if root.childNode(withName: "htCGAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGAStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTitaniumPlateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGASoil(on root: SCNNode) {
        if root.childNode(withName: "htCGASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGASoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTitaniumPlateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGACloth(on root: SCNNode) {
        if root.childNode(withName: "htCGACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGACloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTitaniumPlateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGABase(on root: SCNNode) {
        if root.childNode(withName: "htCGABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGABase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTitaniumPlateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGAShadow(on root: SCNNode) {
        if root.childNode(withName: "htCGAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGAShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTitaniumPlateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTitaniumPlateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
