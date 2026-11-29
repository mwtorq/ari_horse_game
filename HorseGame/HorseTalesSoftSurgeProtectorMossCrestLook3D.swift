import SceneKit
import UIKit

/// Soft HT SoftSurgeProtectorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSurgeProtectorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEAPBlooms(on: root)
        addEAPStems(on: root)
        addEAPLeaves(on: root)
        addEAPBees(on: root)
        addEAPDew(on: root)
        addEAPGrass(on: root)
        addEAPButterfly(on: root)
        addEAPStone(on: root)
        addEAPSoil(on: root)
        addEAPCloth(on: root)
        addEAPBase(on: root)
        addEAPShadow(on: root)
        polishSoftSurgeProtectorMossCrestMaterials(on: root)
    }

    private static func addEAPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEAPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSurgeProtectorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAPStems(on root: SCNNode) {
        if root.childNode(withName: "htEAPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSurgeProtectorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEAPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSurgeProtectorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEAPBees(on root: SCNNode) {
        if root.childNode(withName: "htEAPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSurgeProtectorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAPDew(on root: SCNNode) {
        if root.childNode(withName: "htEAPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSurgeProtectorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEAPGrass(on root: SCNNode) {
        if root.childNode(withName: "htEAPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSurgeProtectorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEAPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEAPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSurgeProtectorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAPStone(on root: SCNNode) {
        if root.childNode(withName: "htEAPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSurgeProtectorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAPSoil(on root: SCNNode) {
        if root.childNode(withName: "htEAPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSurgeProtectorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAPCloth(on root: SCNNode) {
        if root.childNode(withName: "htEAPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSurgeProtectorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAPBase(on root: SCNNode) {
        if root.childNode(withName: "htEAPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSurgeProtectorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAPShadow(on root: SCNNode) {
        if root.childNode(withName: "htEAPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSurgeProtectorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSurgeProtectorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
