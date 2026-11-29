import SceneKit
import UIKit

/// Soft HT SoftStableThreshMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableThreshMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGQZBlooms(on: root)
        addGQZStems(on: root)
        addGQZLeaves(on: root)
        addGQZBees(on: root)
        addGQZDew(on: root)
        addGQZGrass(on: root)
        addGQZButterfly(on: root)
        addGQZStone(on: root)
        addGQZSoil(on: root)
        addGQZCloth(on: root)
        addGQZBase(on: root)
        addGQZShadow(on: root)
        polishSoftStableThreshMossCrestMaterials(on: root)
    }

    private static func addGQZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGQZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableThreshMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQZStems(on root: SCNNode) {
        if root.childNode(withName: "htGQZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableThreshMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGQZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableThreshMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGQZBees(on root: SCNNode) {
        if root.childNode(withName: "htGQZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableThreshMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQZDew(on root: SCNNode) {
        if root.childNode(withName: "htGQZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableThreshMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGQZGrass(on root: SCNNode) {
        if root.childNode(withName: "htGQZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableThreshMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGQZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGQZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableThreshMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQZStone(on root: SCNNode) {
        if root.childNode(withName: "htGQZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableThreshMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQZSoil(on root: SCNNode) {
        if root.childNode(withName: "htGQZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStableThreshMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQZCloth(on root: SCNNode) {
        if root.childNode(withName: "htGQZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStableThreshMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQZBase(on root: SCNNode) {
        if root.childNode(withName: "htGQZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStableThreshMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQZShadow(on root: SCNNode) {
        if root.childNode(withName: "htGQZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStableThreshMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableThreshMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
