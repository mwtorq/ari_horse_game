import SceneKit
import UIKit

/// Soft HT SoftSashBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSashBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDHPBlooms(on: root)
        addDHPStems(on: root)
        addDHPLeaves(on: root)
        addDHPBees(on: root)
        addDHPDew(on: root)
        addDHPGrass(on: root)
        addDHPButterfly(on: root)
        addDHPStone(on: root)
        addDHPSoil(on: root)
        addDHPCloth(on: root)
        addDHPBase(on: root)
        addDHPShadow(on: root)
        polishSoftSashBrushMossCrestMaterials(on: root)
    }

    private static func addDHPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDHPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHPBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSashBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHPStems(on root: SCNNode) {
        if root.childNode(withName: "htDHPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHPStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSashBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDHPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHPLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSashBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDHPBees(on root: SCNNode) {
        if root.childNode(withName: "htDHPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHPBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSashBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHPDew(on root: SCNNode) {
        if root.childNode(withName: "htDHPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHPDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSashBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDHPGrass(on root: SCNNode) {
        if root.childNode(withName: "htDHPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHPGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSashBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDHPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDHPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHPButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSashBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHPStone(on root: SCNNode) {
        if root.childNode(withName: "htDHPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHPStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSashBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHPSoil(on root: SCNNode) {
        if root.childNode(withName: "htDHPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHPSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSashBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHPCloth(on root: SCNNode) {
        if root.childNode(withName: "htDHPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHPCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSashBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHPBase(on root: SCNNode) {
        if root.childNode(withName: "htDHPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHPBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSashBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHPShadow(on root: SCNNode) {
        if root.childNode(withName: "htDHPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHPShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSashBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSashBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
