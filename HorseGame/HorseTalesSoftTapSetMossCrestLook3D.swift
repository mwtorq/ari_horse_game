import SceneKit
import UIKit

/// Soft HT SoftTapSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTapSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEEZBlooms(on: root)
        addEEZStems(on: root)
        addEEZLeaves(on: root)
        addEEZBees(on: root)
        addEEZDew(on: root)
        addEEZGrass(on: root)
        addEEZButterfly(on: root)
        addEEZStone(on: root)
        addEEZSoil(on: root)
        addEEZCloth(on: root)
        addEEZBase(on: root)
        addEEZShadow(on: root)
        polishSoftTapSetMossCrestMaterials(on: root)
    }

    private static func addEEZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEEZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softTapSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEZStems(on root: SCNNode) {
        if root.childNode(withName: "htEEZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softTapSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEEZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softTapSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEEZBees(on root: SCNNode) {
        if root.childNode(withName: "htEEZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softTapSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEZDew(on root: SCNNode) {
        if root.childNode(withName: "htEEZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softTapSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEEZGrass(on root: SCNNode) {
        if root.childNode(withName: "htEEZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softTapSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEEZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEEZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softTapSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEZStone(on root: SCNNode) {
        if root.childNode(withName: "htEEZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softTapSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEZSoil(on root: SCNNode) {
        if root.childNode(withName: "htEEZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTapSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEZCloth(on root: SCNNode) {
        if root.childNode(withName: "htEEZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTapSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEZBase(on root: SCNNode) {
        if root.childNode(withName: "htEEZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTapSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEZShadow(on root: SCNNode) {
        if root.childNode(withName: "htEEZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTapSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTapSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
