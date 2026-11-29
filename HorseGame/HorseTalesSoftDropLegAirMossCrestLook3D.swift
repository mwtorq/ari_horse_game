import SceneKit
import UIKit

/// Soft HT SoftDropLegAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDropLegAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addELVBlooms(on: root)
        addELVStems(on: root)
        addELVLeaves(on: root)
        addELVBees(on: root)
        addELVDew(on: root)
        addELVGrass(on: root)
        addELVButterfly(on: root)
        addELVStone(on: root)
        addELVSoil(on: root)
        addELVCloth(on: root)
        addELVBase(on: root)
        addELVShadow(on: root)
        polishSoftDropLegAirMossCrestMaterials(on: root)
    }

    private static func addELVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htELVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELVBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDropLegAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELVStems(on root: SCNNode) {
        if root.childNode(withName: "htELVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELVStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDropLegAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htELVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELVLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDropLegAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addELVBees(on root: SCNNode) {
        if root.childNode(withName: "htELVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELVBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDropLegAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELVDew(on root: SCNNode) {
        if root.childNode(withName: "htELVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELVDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDropLegAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addELVGrass(on root: SCNNode) {
        if root.childNode(withName: "htELVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELVGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDropLegAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addELVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htELVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELVButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDropLegAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELVStone(on root: SCNNode) {
        if root.childNode(withName: "htELVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELVStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDropLegAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELVSoil(on root: SCNNode) {
        if root.childNode(withName: "htELVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELVSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDropLegAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELVCloth(on root: SCNNode) {
        if root.childNode(withName: "htELVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELVCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDropLegAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELVBase(on root: SCNNode) {
        if root.childNode(withName: "htELVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELVBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDropLegAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELVShadow(on root: SCNNode) {
        if root.childNode(withName: "htELVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELVShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDropLegAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDropLegAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
