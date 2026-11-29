import SceneKit
import UIKit

/// Soft HT SoftTwilightMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTwilightMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHoyBlooms(on: root)
        addHoyStems(on: root)
        addHoyLeaves(on: root)
        addHoyBees(on: root)
        addHoyDew(on: root)
        addHoyGrass(on: root)
        addHoyButterfly(on: root)
        addHoyStone(on: root)
        addHoySoil(on: root)
        addHoyCloth(on: root)
        addHoyBase(on: root)
        addHoyShadow(on: root)
        polishSoftTwilightMossCrestMaterials(on: root)
    }

    private static func addHoyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHoyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoyBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTwilightMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHoyStems(on root: SCNNode) {
        if root.childNode(withName: "htHoyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoyStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTwilightMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHoyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHoyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoyLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTwilightMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHoyBees(on root: SCNNode) {
        if root.childNode(withName: "htHoyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoyBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTwilightMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHoyDew(on root: SCNNode) {
        if root.childNode(withName: "htHoyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoyDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTwilightMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHoyGrass(on root: SCNNode) {
        if root.childNode(withName: "htHoyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoyGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTwilightMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHoyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHoyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoyButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTwilightMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHoyStone(on root: SCNNode) {
        if root.childNode(withName: "htHoyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoyStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTwilightMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHoySoil(on root: SCNNode) {
        if root.childNode(withName: "htHoySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoySoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTwilightMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHoyCloth(on root: SCNNode) {
        if root.childNode(withName: "htHoyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoyCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTwilightMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHoyBase(on root: SCNNode) {
        if root.childNode(withName: "htHoyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoyBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTwilightMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHoyShadow(on root: SCNNode) {
        if root.childNode(withName: "htHoyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHoyShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTwilightMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTwilightMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
