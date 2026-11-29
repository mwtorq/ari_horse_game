import SceneKit
import UIKit

/// Soft HT SoftEarClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEarClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addESZBlooms(on: root)
        addESZStems(on: root)
        addESZLeaves(on: root)
        addESZBees(on: root)
        addESZDew(on: root)
        addESZGrass(on: root)
        addESZButterfly(on: root)
        addESZStone(on: root)
        addESZSoil(on: root)
        addESZCloth(on: root)
        addESZBase(on: root)
        addESZShadow(on: root)
        polishSoftEarClampMossCrestMaterials(on: root)
    }

    private static func addESZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htESZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softEarClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESZStems(on root: SCNNode) {
        if root.childNode(withName: "htESZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softEarClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htESZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softEarClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addESZBees(on root: SCNNode) {
        if root.childNode(withName: "htESZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softEarClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESZDew(on root: SCNNode) {
        if root.childNode(withName: "htESZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softEarClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addESZGrass(on root: SCNNode) {
        if root.childNode(withName: "htESZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softEarClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addESZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htESZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softEarClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESZStone(on root: SCNNode) {
        if root.childNode(withName: "htESZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softEarClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESZSoil(on root: SCNNode) {
        if root.childNode(withName: "htESZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEarClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESZCloth(on root: SCNNode) {
        if root.childNode(withName: "htESZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEarClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESZBase(on root: SCNNode) {
        if root.childNode(withName: "htESZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEarClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESZShadow(on root: SCNNode) {
        if root.childNode(withName: "htESZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEarClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEarClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
