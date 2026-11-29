import SceneKit
import UIKit

/// Soft HT SoftCornerMagnetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCornerMagnetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEUVBlooms(on: root)
        addEUVStems(on: root)
        addEUVLeaves(on: root)
        addEUVBees(on: root)
        addEUVDew(on: root)
        addEUVGrass(on: root)
        addEUVButterfly(on: root)
        addEUVStone(on: root)
        addEUVSoil(on: root)
        addEUVCloth(on: root)
        addEUVBase(on: root)
        addEUVShadow(on: root)
        polishSoftCornerMagnetMossCrestMaterials(on: root)
    }

    private static func addEUVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEUVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUVBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCornerMagnetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUVStems(on root: SCNNode) {
        if root.childNode(withName: "htEUVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUVStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCornerMagnetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEUVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUVLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCornerMagnetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEUVBees(on root: SCNNode) {
        if root.childNode(withName: "htEUVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUVBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCornerMagnetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUVDew(on root: SCNNode) {
        if root.childNode(withName: "htEUVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUVDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCornerMagnetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEUVGrass(on root: SCNNode) {
        if root.childNode(withName: "htEUVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUVGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCornerMagnetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEUVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEUVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUVButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCornerMagnetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUVStone(on root: SCNNode) {
        if root.childNode(withName: "htEUVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUVStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCornerMagnetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUVSoil(on root: SCNNode) {
        if root.childNode(withName: "htEUVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUVSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCornerMagnetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUVCloth(on root: SCNNode) {
        if root.childNode(withName: "htEUVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUVCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCornerMagnetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUVBase(on root: SCNNode) {
        if root.childNode(withName: "htEUVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUVBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCornerMagnetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUVShadow(on root: SCNNode) {
        if root.childNode(withName: "htEUVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUVShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCornerMagnetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCornerMagnetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
