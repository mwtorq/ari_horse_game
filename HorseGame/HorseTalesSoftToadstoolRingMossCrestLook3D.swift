import SceneKit
import UIKit

/// Soft HT SoftToadstoolRingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftToadstoolRingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEfpBlooms(on: root)
        addEfpStems(on: root)
        addEfpLeaves(on: root)
        addEfpBees(on: root)
        addEfpDew(on: root)
        addEfpGrass(on: root)
        addEfpButterfly(on: root)
        addEfpStone(on: root)
        addEfpSoil(on: root)
        addEfpCloth(on: root)
        addEfpBase(on: root)
        addEfpShadow(on: root)
        polishSoftToadstoolRingMossCrestMaterials(on: root)
    }

    private static func addEfpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEfpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEfpBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softToadstoolRingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEfpStems(on root: SCNNode) {
        if root.childNode(withName: "htEfpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEfpStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softToadstoolRingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEfpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEfpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEfpLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softToadstoolRingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEfpBees(on root: SCNNode) {
        if root.childNode(withName: "htEfpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEfpBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softToadstoolRingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEfpDew(on root: SCNNode) {
        if root.childNode(withName: "htEfpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEfpDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softToadstoolRingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEfpGrass(on root: SCNNode) {
        if root.childNode(withName: "htEfpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEfpGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softToadstoolRingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEfpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEfpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEfpButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softToadstoolRingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEfpStone(on root: SCNNode) {
        if root.childNode(withName: "htEfpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEfpStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softToadstoolRingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEfpSoil(on root: SCNNode) {
        if root.childNode(withName: "htEfpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEfpSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softToadstoolRingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEfpCloth(on root: SCNNode) {
        if root.childNode(withName: "htEfpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEfpCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softToadstoolRingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEfpBase(on root: SCNNode) {
        if root.childNode(withName: "htEfpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEfpBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softToadstoolRingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEfpShadow(on root: SCNNode) {
        if root.childNode(withName: "htEfpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEfpShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softToadstoolRingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftToadstoolRingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
