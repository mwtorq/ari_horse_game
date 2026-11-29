import SceneKit
import UIKit

/// Soft HT SoftYardlongBeanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftYardlongBeanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addACLBlooms(on: root)
        addACLStems(on: root)
        addACLLeaves(on: root)
        addACLBees(on: root)
        addACLDew(on: root)
        addACLGrass(on: root)
        addACLButterfly(on: root)
        addACLStone(on: root)
        addACLSoil(on: root)
        addACLCloth(on: root)
        addACLBase(on: root)
        addACLShadow(on: root)
        polishSoftYardlongBeanMossCrestMaterials(on: root)
    }

    private static func addACLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htACLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softYardlongBeanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACLStems(on root: SCNNode) {
        if root.childNode(withName: "htACLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softYardlongBeanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htACLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softYardlongBeanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addACLBees(on root: SCNNode) {
        if root.childNode(withName: "htACLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softYardlongBeanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACLDew(on root: SCNNode) {
        if root.childNode(withName: "htACLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softYardlongBeanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addACLGrass(on root: SCNNode) {
        if root.childNode(withName: "htACLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softYardlongBeanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addACLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htACLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softYardlongBeanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACLStone(on root: SCNNode) {
        if root.childNode(withName: "htACLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softYardlongBeanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACLSoil(on root: SCNNode) {
        if root.childNode(withName: "htACLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softYardlongBeanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACLCloth(on root: SCNNode) {
        if root.childNode(withName: "htACLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softYardlongBeanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACLBase(on root: SCNNode) {
        if root.childNode(withName: "htACLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softYardlongBeanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACLShadow(on root: SCNNode) {
        if root.childNode(withName: "htACLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softYardlongBeanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftYardlongBeanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
