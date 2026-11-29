import SceneKit
import UIKit

/// Soft HT SoftPullClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPullClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEGZBlooms(on: root)
        addEGZStems(on: root)
        addEGZLeaves(on: root)
        addEGZBees(on: root)
        addEGZDew(on: root)
        addEGZGrass(on: root)
        addEGZButterfly(on: root)
        addEGZStone(on: root)
        addEGZSoil(on: root)
        addEGZCloth(on: root)
        addEGZBase(on: root)
        addEGZShadow(on: root)
        polishSoftPullClampMossCrestMaterials(on: root)
    }

    private static func addEGZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEGZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPullClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGZStems(on root: SCNNode) {
        if root.childNode(withName: "htEGZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPullClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEGZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPullClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEGZBees(on root: SCNNode) {
        if root.childNode(withName: "htEGZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPullClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGZDew(on root: SCNNode) {
        if root.childNode(withName: "htEGZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPullClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEGZGrass(on root: SCNNode) {
        if root.childNode(withName: "htEGZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPullClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEGZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEGZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPullClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGZStone(on root: SCNNode) {
        if root.childNode(withName: "htEGZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPullClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGZSoil(on root: SCNNode) {
        if root.childNode(withName: "htEGZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPullClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGZCloth(on root: SCNNode) {
        if root.childNode(withName: "htEGZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPullClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGZBase(on root: SCNNode) {
        if root.childNode(withName: "htEGZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPullClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGZShadow(on root: SCNNode) {
        if root.childNode(withName: "htEGZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPullClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPullClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
