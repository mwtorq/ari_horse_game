import SceneKit
import UIKit

/// Soft HT SoftTurntableWeldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTurntableWeldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEJVBlooms(on: root)
        addEJVStems(on: root)
        addEJVLeaves(on: root)
        addEJVBees(on: root)
        addEJVDew(on: root)
        addEJVGrass(on: root)
        addEJVButterfly(on: root)
        addEJVStone(on: root)
        addEJVSoil(on: root)
        addEJVCloth(on: root)
        addEJVBase(on: root)
        addEJVShadow(on: root)
        polishSoftTurntableWeldMossCrestMaterials(on: root)
    }

    private static func addEJVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEJVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTurntableWeldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJVStems(on root: SCNNode) {
        if root.childNode(withName: "htEJVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTurntableWeldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEJVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTurntableWeldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEJVBees(on root: SCNNode) {
        if root.childNode(withName: "htEJVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTurntableWeldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJVDew(on root: SCNNode) {
        if root.childNode(withName: "htEJVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTurntableWeldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEJVGrass(on root: SCNNode) {
        if root.childNode(withName: "htEJVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTurntableWeldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEJVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEJVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTurntableWeldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJVStone(on root: SCNNode) {
        if root.childNode(withName: "htEJVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTurntableWeldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJVSoil(on root: SCNNode) {
        if root.childNode(withName: "htEJVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTurntableWeldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJVCloth(on root: SCNNode) {
        if root.childNode(withName: "htEJVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTurntableWeldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJVBase(on root: SCNNode) {
        if root.childNode(withName: "htEJVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTurntableWeldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJVShadow(on root: SCNNode) {
        if root.childNode(withName: "htEJVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTurntableWeldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTurntableWeldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
