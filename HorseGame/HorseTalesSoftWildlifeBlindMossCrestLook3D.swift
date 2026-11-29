import SceneKit
import UIKit

/// Soft HT SoftWildlifeBlindMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWildlifeBlindMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDSVBlooms(on: root)
        addDSVStems(on: root)
        addDSVLeaves(on: root)
        addDSVBees(on: root)
        addDSVDew(on: root)
        addDSVGrass(on: root)
        addDSVButterfly(on: root)
        addDSVStone(on: root)
        addDSVSoil(on: root)
        addDSVCloth(on: root)
        addDSVBase(on: root)
        addDSVShadow(on: root)
        polishSoftWildlifeBlindMossCrestMaterials(on: root)
    }

    private static func addDSVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDSVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWildlifeBlindMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSVStems(on root: SCNNode) {
        if root.childNode(withName: "htDSVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWildlifeBlindMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDSVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWildlifeBlindMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDSVBees(on root: SCNNode) {
        if root.childNode(withName: "htDSVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWildlifeBlindMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSVDew(on root: SCNNode) {
        if root.childNode(withName: "htDSVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWildlifeBlindMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDSVGrass(on root: SCNNode) {
        if root.childNode(withName: "htDSVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWildlifeBlindMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDSVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDSVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWildlifeBlindMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSVStone(on root: SCNNode) {
        if root.childNode(withName: "htDSVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWildlifeBlindMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSVSoil(on root: SCNNode) {
        if root.childNode(withName: "htDSVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWildlifeBlindMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSVCloth(on root: SCNNode) {
        if root.childNode(withName: "htDSVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWildlifeBlindMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSVBase(on root: SCNNode) {
        if root.childNode(withName: "htDSVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWildlifeBlindMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSVShadow(on root: SCNNode) {
        if root.childNode(withName: "htDSVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWildlifeBlindMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWildlifeBlindMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
