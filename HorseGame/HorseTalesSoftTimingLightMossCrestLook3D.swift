import SceneKit
import UIKit

/// Soft HT SoftTimingLightMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTimingLightMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addECZBlooms(on: root)
        addECZStems(on: root)
        addECZLeaves(on: root)
        addECZBees(on: root)
        addECZDew(on: root)
        addECZGrass(on: root)
        addECZButterfly(on: root)
        addECZStone(on: root)
        addECZSoil(on: root)
        addECZCloth(on: root)
        addECZBase(on: root)
        addECZShadow(on: root)
        polishSoftTimingLightMossCrestMaterials(on: root)
    }

    private static func addECZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htECZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTimingLightMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECZStems(on root: SCNNode) {
        if root.childNode(withName: "htECZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTimingLightMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htECZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTimingLightMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addECZBees(on root: SCNNode) {
        if root.childNode(withName: "htECZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTimingLightMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECZDew(on root: SCNNode) {
        if root.childNode(withName: "htECZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTimingLightMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addECZGrass(on root: SCNNode) {
        if root.childNode(withName: "htECZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTimingLightMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addECZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htECZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTimingLightMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECZStone(on root: SCNNode) {
        if root.childNode(withName: "htECZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTimingLightMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECZSoil(on root: SCNNode) {
        if root.childNode(withName: "htECZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTimingLightMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECZCloth(on root: SCNNode) {
        if root.childNode(withName: "htECZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTimingLightMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECZBase(on root: SCNNode) {
        if root.childNode(withName: "htECZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTimingLightMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECZShadow(on root: SCNNode) {
        if root.childNode(withName: "htECZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTimingLightMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTimingLightMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
