import SceneKit
import UIKit

/// Soft HT SoftMoonbeamMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMoonbeamMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXoyBlooms(on: root)
        addXoyStems(on: root)
        addXoyLeaves(on: root)
        addXoyBees(on: root)
        addXoyDew(on: root)
        addXoyGrass(on: root)
        addXoyButterfly(on: root)
        addXoyStone(on: root)
        addXoySoil(on: root)
        addXoyCloth(on: root)
        addXoyBase(on: root)
        addXoyShadow(on: root)
        polishSoftMoonbeamMossCrestMaterials(on: root)
    }

    private static func addXoyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXoyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXoyBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMoonbeamMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXoyStems(on root: SCNNode) {
        if root.childNode(withName: "htXoyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXoyStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMoonbeamMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXoyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXoyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXoyLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMoonbeamMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXoyBees(on root: SCNNode) {
        if root.childNode(withName: "htXoyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXoyBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMoonbeamMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXoyDew(on root: SCNNode) {
        if root.childNode(withName: "htXoyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXoyDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMoonbeamMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXoyGrass(on root: SCNNode) {
        if root.childNode(withName: "htXoyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXoyGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMoonbeamMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXoyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXoyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXoyButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMoonbeamMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXoyStone(on root: SCNNode) {
        if root.childNode(withName: "htXoyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXoyStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMoonbeamMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXoySoil(on root: SCNNode) {
        if root.childNode(withName: "htXoySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXoySoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMoonbeamMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXoyCloth(on root: SCNNode) {
        if root.childNode(withName: "htXoyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXoyCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMoonbeamMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXoyBase(on root: SCNNode) {
        if root.childNode(withName: "htXoyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXoyBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMoonbeamMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXoyShadow(on root: SCNNode) {
        if root.childNode(withName: "htXoyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXoyShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMoonbeamMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMoonbeamMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
