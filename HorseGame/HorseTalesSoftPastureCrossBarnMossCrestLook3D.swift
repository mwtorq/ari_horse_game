import SceneKit
import UIKit

/// Soft HT SoftPastureCrossBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPastureCrossBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGZZBlooms(on: root)
        addGZZStems(on: root)
        addGZZLeaves(on: root)
        addGZZBees(on: root)
        addGZZDew(on: root)
        addGZZGrass(on: root)
        addGZZButterfly(on: root)
        addGZZStone(on: root)
        addGZZSoil(on: root)
        addGZZCloth(on: root)
        addGZZBase(on: root)
        addGZZShadow(on: root)
        polishSoftPastureCrossBarnMossCrestMaterials(on: root)
    }

    private static func addGZZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGZZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softPastureCrossBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZZStems(on root: SCNNode) {
        if root.childNode(withName: "htGZZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softPastureCrossBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGZZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softPastureCrossBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGZZBees(on root: SCNNode) {
        if root.childNode(withName: "htGZZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softPastureCrossBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZZDew(on root: SCNNode) {
        if root.childNode(withName: "htGZZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softPastureCrossBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGZZGrass(on root: SCNNode) {
        if root.childNode(withName: "htGZZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softPastureCrossBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGZZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGZZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softPastureCrossBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZZStone(on root: SCNNode) {
        if root.childNode(withName: "htGZZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softPastureCrossBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZZSoil(on root: SCNNode) {
        if root.childNode(withName: "htGZZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPastureCrossBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZZCloth(on root: SCNNode) {
        if root.childNode(withName: "htGZZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPastureCrossBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZZBase(on root: SCNNode) {
        if root.childNode(withName: "htGZZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPastureCrossBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZZShadow(on root: SCNNode) {
        if root.childNode(withName: "htGZZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPastureCrossBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPastureCrossBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
