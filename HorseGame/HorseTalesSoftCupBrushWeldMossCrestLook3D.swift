import SceneKit
import UIKit

/// Soft HT SoftCupBrushWeldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupBrushWeldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEKPBlooms(on: root)
        addEKPStems(on: root)
        addEKPLeaves(on: root)
        addEKPBees(on: root)
        addEKPDew(on: root)
        addEKPGrass(on: root)
        addEKPButterfly(on: root)
        addEKPStone(on: root)
        addEKPSoil(on: root)
        addEKPCloth(on: root)
        addEKPBase(on: root)
        addEKPShadow(on: root)
        polishSoftCupBrushWeldMossCrestMaterials(on: root)
    }

    private static func addEKPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEKPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupBrushWeldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKPStems(on root: SCNNode) {
        if root.childNode(withName: "htEKPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupBrushWeldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEKPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupBrushWeldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEKPBees(on root: SCNNode) {
        if root.childNode(withName: "htEKPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupBrushWeldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKPDew(on root: SCNNode) {
        if root.childNode(withName: "htEKPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupBrushWeldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEKPGrass(on root: SCNNode) {
        if root.childNode(withName: "htEKPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupBrushWeldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEKPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEKPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupBrushWeldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKPStone(on root: SCNNode) {
        if root.childNode(withName: "htEKPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupBrushWeldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKPSoil(on root: SCNNode) {
        if root.childNode(withName: "htEKPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCupBrushWeldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKPCloth(on root: SCNNode) {
        if root.childNode(withName: "htEKPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCupBrushWeldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKPBase(on root: SCNNode) {
        if root.childNode(withName: "htEKPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCupBrushWeldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKPShadow(on root: SCNNode) {
        if root.childNode(withName: "htEKPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCupBrushWeldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupBrushWeldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
