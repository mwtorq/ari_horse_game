import SceneKit
import UIKit

/// Soft HT ButtercupPatch accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesButtercupPatchLook3D {

    static func applyAll(on root: SCNNode) {
        addBcpBlooms(on: root)
        addBcpStems(on: root)
        addBcpLeaves(on: root)
        addBcpBees(on: root)
        addBcpDew(on: root)
        addBcpGrass(on: root)
        addBcpButterfly(on: root)
        addBcpStone(on: root)
        addBcpSoil(on: root)
        addBcpCloth(on: root)
        addBcpBase(on: root)
        addBcpShadow(on: root)
        polishButtercupPatchMaterials(on: root)
    }

    private static func addBcpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBcpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcpBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.buttercupPatchBloom(index: i)
            b.position = SCNVector3(p.x + 0.85 + Float(i % 4) * 0.12, 0.1, p.z + -0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBcpStems(on root: SCNNode) {
        if root.childNode(withName: "htBcpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcpStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.buttercupPatchStem(index: i)
            st.position = SCNVector3(p.x + 0.85 + Float(i % 4) * 0.12, 0.05, p.z + -0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBcpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBcpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcpLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.buttercupPatchLeaf(index: i)
            l.position = SCNVector3(p.x + 0.7999999999999999 + Float(i) * 0.12, 0.13, p.z + -0.6000000000000001)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBcpBees(on root: SCNNode) {
        if root.childNode(withName: "htBcpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcpBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.buttercupPatchBee(index: i)
            b.position = SCNVector3(p.x + 0.95 + Float(i) * 0.12, 0.18, p.z + -0.45000000000000007)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBcpDew(on root: SCNNode) {
        if root.childNode(withName: "htBcpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcpDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.buttercupPatchDew(index: i)
            d.position = SCNVector3(p.x + 0.9 + Float(i) * 0.08, 0.06, p.z + -0.5)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBcpGrass(on root: SCNNode) {
        if root.childNode(withName: "htBcpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcpGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.buttercupPatchGrass(index: i)
            g.position = SCNVector3(p.x + 0.75 + Float(i) * 0.1, 0.12000000000000001, p.z + -0.65)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBcpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBcpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcpButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.buttercupPatchButterfly(index: i)
            b.position = SCNVector3(p.x + 1.0 + Float(i) * 0.2, 0.24, p.z + -0.4)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBcpStone(on root: SCNNode) {
        if root.childNode(withName: "htBcpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcpStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.buttercupPatchStone(index: i)
            st.position = SCNVector3(p.x + 0.7 + Float(i) * 0.18, 0.05, p.z + -0.4)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBcpSoil(on root: SCNNode) {
        if root.childNode(withName: "htBcpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcpSoil"
        let p = WorldCoords3D.place(.lawn)
        let so = GeometryKit3D.buttercupPatchSoil()
        so.position = SCNVector3(p.x + 1.0, 0.03, p.z + -0.5)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addBcpCloth(on root: SCNNode) {
        if root.childNode(withName: "htBcpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcpCloth"
        let p = WorldCoords3D.place(.lawn)
        let c = GeometryKit3D.buttercupPatchCloth()
        c.position = SCNVector3(p.x + 1.0, 0.04, p.z + -0.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addBcpBase(on root: SCNNode) {
        if root.childNode(withName: "htBcpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcpBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.buttercupPatchBase()
        b.position = SCNVector3(p.x + 1.0, 0.01, p.z + -0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addBcpShadow(on root: SCNNode) {
        if root.childNode(withName: "htBcpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcpShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.buttercupPatchShadow()
        sh.position = SCNVector3(p.x + 1.0, 0.005, p.z + -0.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishButtercupPatchMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
