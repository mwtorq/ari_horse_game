import SceneKit
import UIKit

/// Soft HT SoftTendonBootHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTendonBootHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFBVBlooms(on: root)
        addFBVStems(on: root)
        addFBVLeaves(on: root)
        addFBVBees(on: root)
        addFBVDew(on: root)
        addFBVGrass(on: root)
        addFBVButterfly(on: root)
        addFBVStone(on: root)
        addFBVSoil(on: root)
        addFBVCloth(on: root)
        addFBVBase(on: root)
        addFBVShadow(on: root)
        polishSoftTendonBootHoofMossCrestMaterials(on: root)
    }

    private static func addFBVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFBVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBVBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTendonBootHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBVStems(on root: SCNNode) {
        if root.childNode(withName: "htFBVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBVStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTendonBootHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFBVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBVLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTendonBootHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFBVBees(on root: SCNNode) {
        if root.childNode(withName: "htFBVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBVBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTendonBootHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBVDew(on root: SCNNode) {
        if root.childNode(withName: "htFBVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBVDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTendonBootHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFBVGrass(on root: SCNNode) {
        if root.childNode(withName: "htFBVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBVGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTendonBootHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFBVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFBVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBVButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTendonBootHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBVStone(on root: SCNNode) {
        if root.childNode(withName: "htFBVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBVStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTendonBootHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBVSoil(on root: SCNNode) {
        if root.childNode(withName: "htFBVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBVSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTendonBootHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBVCloth(on root: SCNNode) {
        if root.childNode(withName: "htFBVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBVCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTendonBootHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBVBase(on root: SCNNode) {
        if root.childNode(withName: "htFBVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBVBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTendonBootHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBVShadow(on root: SCNNode) {
        if root.childNode(withName: "htFBVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBVShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTendonBootHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTendonBootHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
