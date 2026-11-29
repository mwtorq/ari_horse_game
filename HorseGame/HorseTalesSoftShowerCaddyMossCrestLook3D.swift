import SceneKit
import UIKit

/// Soft HT SoftShowerCaddyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShowerCaddyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDYVBlooms(on: root)
        addDYVStems(on: root)
        addDYVLeaves(on: root)
        addDYVBees(on: root)
        addDYVDew(on: root)
        addDYVGrass(on: root)
        addDYVButterfly(on: root)
        addDYVStone(on: root)
        addDYVSoil(on: root)
        addDYVCloth(on: root)
        addDYVBase(on: root)
        addDYVShadow(on: root)
        polishSoftShowerCaddyMossCrestMaterials(on: root)
    }

    private static func addDYVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDYVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softShowerCaddyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYVStems(on root: SCNNode) {
        if root.childNode(withName: "htDYVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softShowerCaddyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDYVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softShowerCaddyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDYVBees(on root: SCNNode) {
        if root.childNode(withName: "htDYVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softShowerCaddyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYVDew(on root: SCNNode) {
        if root.childNode(withName: "htDYVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softShowerCaddyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDYVGrass(on root: SCNNode) {
        if root.childNode(withName: "htDYVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softShowerCaddyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDYVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDYVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softShowerCaddyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYVStone(on root: SCNNode) {
        if root.childNode(withName: "htDYVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softShowerCaddyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYVSoil(on root: SCNNode) {
        if root.childNode(withName: "htDYVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShowerCaddyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYVCloth(on root: SCNNode) {
        if root.childNode(withName: "htDYVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShowerCaddyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYVBase(on root: SCNNode) {
        if root.childNode(withName: "htDYVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShowerCaddyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYVShadow(on root: SCNNode) {
        if root.childNode(withName: "htDYVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShowerCaddyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShowerCaddyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
