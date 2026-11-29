import SceneKit
import UIKit

/// Soft HT SoftBootLegTendonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLegTendonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHSXBlooms(on: root)
        addHSXStems(on: root)
        addHSXLeaves(on: root)
        addHSXBees(on: root)
        addHSXDew(on: root)
        addHSXGrass(on: root)
        addHSXButterfly(on: root)
        addHSXStone(on: root)
        addHSXSoil(on: root)
        addHSXCloth(on: root)
        addHSXBase(on: root)
        addHSXShadow(on: root)
        polishSoftBootLegTendonMossCrestMaterials(on: root)
    }

    private static func addHSXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHSXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLegTendonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSXStems(on root: SCNNode) {
        if root.childNode(withName: "htHSXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLegTendonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHSXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLegTendonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHSXBees(on root: SCNNode) {
        if root.childNode(withName: "htHSXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLegTendonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSXDew(on root: SCNNode) {
        if root.childNode(withName: "htHSXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLegTendonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHSXGrass(on root: SCNNode) {
        if root.childNode(withName: "htHSXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLegTendonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHSXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHSXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLegTendonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSXStone(on root: SCNNode) {
        if root.childNode(withName: "htHSXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLegTendonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSXSoil(on root: SCNNode) {
        if root.childNode(withName: "htHSXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBootLegTendonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSXCloth(on root: SCNNode) {
        if root.childNode(withName: "htHSXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBootLegTendonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSXBase(on root: SCNNode) {
        if root.childNode(withName: "htHSXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBootLegTendonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSXShadow(on root: SCNNode) {
        if root.childNode(withName: "htHSXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBootLegTendonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLegTendonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
