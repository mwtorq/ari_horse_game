import SceneKit
import UIKit

/// Soft HT SoftCoronaryWrapHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoronaryWrapHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFCVBlooms(on: root)
        addFCVStems(on: root)
        addFCVLeaves(on: root)
        addFCVBees(on: root)
        addFCVDew(on: root)
        addFCVGrass(on: root)
        addFCVButterfly(on: root)
        addFCVStone(on: root)
        addFCVSoil(on: root)
        addFCVCloth(on: root)
        addFCVBase(on: root)
        addFCVShadow(on: root)
        polishSoftCoronaryWrapHoofMossCrestMaterials(on: root)
    }

    private static func addFCVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFCVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoronaryWrapHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCVStems(on root: SCNNode) {
        if root.childNode(withName: "htFCVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoronaryWrapHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFCVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoronaryWrapHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFCVBees(on root: SCNNode) {
        if root.childNode(withName: "htFCVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoronaryWrapHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCVDew(on root: SCNNode) {
        if root.childNode(withName: "htFCVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoronaryWrapHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFCVGrass(on root: SCNNode) {
        if root.childNode(withName: "htFCVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoronaryWrapHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFCVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFCVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoronaryWrapHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCVStone(on root: SCNNode) {
        if root.childNode(withName: "htFCVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoronaryWrapHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCVSoil(on root: SCNNode) {
        if root.childNode(withName: "htFCVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCoronaryWrapHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCVCloth(on root: SCNNode) {
        if root.childNode(withName: "htFCVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCoronaryWrapHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCVBase(on root: SCNNode) {
        if root.childNode(withName: "htFCVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCoronaryWrapHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCVShadow(on root: SCNNode) {
        if root.childNode(withName: "htFCVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCoronaryWrapHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoronaryWrapHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
