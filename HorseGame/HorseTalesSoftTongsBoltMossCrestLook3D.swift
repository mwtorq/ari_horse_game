import SceneKit
import UIKit

/// Soft HT SoftTongsBoltMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTongsBoltMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEYIBlooms(on: root)
        addEYIStems(on: root)
        addEYILeaves(on: root)
        addEYIBees(on: root)
        addEYIDew(on: root)
        addEYIGrass(on: root)
        addEYIButterfly(on: root)
        addEYIStone(on: root)
        addEYISoil(on: root)
        addEYICloth(on: root)
        addEYIBase(on: root)
        addEYIShadow(on: root)
        polishSoftTongsBoltMossCrestMaterials(on: root)
    }

    private static func addEYIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEYIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTongsBoltMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYIStems(on root: SCNNode) {
        if root.childNode(withName: "htEYIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTongsBoltMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYILeaves(on root: SCNNode) {
        if root.childNode(withName: "htEYILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTongsBoltMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEYIBees(on root: SCNNode) {
        if root.childNode(withName: "htEYIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTongsBoltMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYIDew(on root: SCNNode) {
        if root.childNode(withName: "htEYIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTongsBoltMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEYIGrass(on root: SCNNode) {
        if root.childNode(withName: "htEYIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTongsBoltMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEYIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEYIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTongsBoltMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYIStone(on root: SCNNode) {
        if root.childNode(withName: "htEYIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTongsBoltMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYISoil(on root: SCNNode) {
        if root.childNode(withName: "htEYISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTongsBoltMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYICloth(on root: SCNNode) {
        if root.childNode(withName: "htEYICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTongsBoltMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYIBase(on root: SCNNode) {
        if root.childNode(withName: "htEYIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTongsBoltMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYIShadow(on root: SCNNode) {
        if root.childNode(withName: "htEYIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTongsBoltMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTongsBoltMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
