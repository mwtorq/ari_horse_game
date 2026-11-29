import SceneKit
import UIKit

/// Soft HT SoftBlanketDryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketDryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHQXBlooms(on: root)
        addHQXStems(on: root)
        addHQXLeaves(on: root)
        addHQXBees(on: root)
        addHQXDew(on: root)
        addHQXGrass(on: root)
        addHQXButterfly(on: root)
        addHQXStone(on: root)
        addHQXSoil(on: root)
        addHQXCloth(on: root)
        addHQXBase(on: root)
        addHQXShadow(on: root)
        polishSoftBlanketDryMossCrestMaterials(on: root)
    }

    private static func addHQXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHQXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketDryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQXStems(on root: SCNNode) {
        if root.childNode(withName: "htHQXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketDryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHQXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketDryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHQXBees(on root: SCNNode) {
        if root.childNode(withName: "htHQXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketDryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQXDew(on root: SCNNode) {
        if root.childNode(withName: "htHQXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketDryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHQXGrass(on root: SCNNode) {
        if root.childNode(withName: "htHQXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketDryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHQXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHQXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketDryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQXStone(on root: SCNNode) {
        if root.childNode(withName: "htHQXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketDryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQXSoil(on root: SCNNode) {
        if root.childNode(withName: "htHQXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBlanketDryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQXCloth(on root: SCNNode) {
        if root.childNode(withName: "htHQXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBlanketDryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQXBase(on root: SCNNode) {
        if root.childNode(withName: "htHQXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBlanketDryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQXShadow(on root: SCNNode) {
        if root.childNode(withName: "htHQXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBlanketDryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketDryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
