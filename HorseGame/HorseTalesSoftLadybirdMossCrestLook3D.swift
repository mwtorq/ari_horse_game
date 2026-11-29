import SceneKit
import UIKit

/// Soft HT SoftLadybirdMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLadybirdMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUbpBlooms(on: root)
        addUbpStems(on: root)
        addUbpLeaves(on: root)
        addUbpBees(on: root)
        addUbpDew(on: root)
        addUbpGrass(on: root)
        addUbpButterfly(on: root)
        addUbpStone(on: root)
        addUbpSoil(on: root)
        addUbpCloth(on: root)
        addUbpBase(on: root)
        addUbpShadow(on: root)
        polishSoftLadybirdMossCrestMaterials(on: root)
    }

    private static func addUbpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUbpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbpBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLadybirdMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUbpStems(on root: SCNNode) {
        if root.childNode(withName: "htUbpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbpStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLadybirdMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUbpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUbpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbpLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLadybirdMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUbpBees(on root: SCNNode) {
        if root.childNode(withName: "htUbpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbpBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLadybirdMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUbpDew(on root: SCNNode) {
        if root.childNode(withName: "htUbpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbpDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLadybirdMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUbpGrass(on root: SCNNode) {
        if root.childNode(withName: "htUbpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbpGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLadybirdMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUbpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUbpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbpButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLadybirdMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUbpStone(on root: SCNNode) {
        if root.childNode(withName: "htUbpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbpStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLadybirdMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUbpSoil(on root: SCNNode) {
        if root.childNode(withName: "htUbpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbpSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLadybirdMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUbpCloth(on root: SCNNode) {
        if root.childNode(withName: "htUbpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbpCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLadybirdMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUbpBase(on root: SCNNode) {
        if root.childNode(withName: "htUbpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbpBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLadybirdMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUbpShadow(on root: SCNNode) {
        if root.childNode(withName: "htUbpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbpShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLadybirdMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLadybirdMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
