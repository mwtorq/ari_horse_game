import SceneKit
import UIKit

/// Soft HT SoftSlopeBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSlopeBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSlpBlooms(on: root)
        addSlpStems(on: root)
        addSlpLeaves(on: root)
        addSlpBees(on: root)
        addSlpDew(on: root)
        addSlpGrass(on: root)
        addSlpButterfly(on: root)
        addSlpStone(on: root)
        addSlpSoil(on: root)
        addSlpCloth(on: root)
        addSlpBase(on: root)
        addSlpShadow(on: root)
        polishSoftSlopeBlazingCrestMaterials(on: root)
    }

    private static func addSlpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSlpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlpBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSlopeBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlpStems(on root: SCNNode) {
        if root.childNode(withName: "htSlpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlpStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSlopeBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSlpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSlpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlpLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSlopeBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSlpBees(on root: SCNNode) {
        if root.childNode(withName: "htSlpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlpBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSlopeBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlpDew(on root: SCNNode) {
        if root.childNode(withName: "htSlpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlpDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSlopeBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSlpGrass(on root: SCNNode) {
        if root.childNode(withName: "htSlpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlpGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSlopeBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSlpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSlpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlpButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSlopeBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlpStone(on root: SCNNode) {
        if root.childNode(withName: "htSlpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlpStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSlopeBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSlpSoil(on root: SCNNode) {
        if root.childNode(withName: "htSlpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlpSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSlopeBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlpCloth(on root: SCNNode) {
        if root.childNode(withName: "htSlpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlpCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSlopeBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlpBase(on root: SCNNode) {
        if root.childNode(withName: "htSlpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlpBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSlopeBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlpShadow(on root: SCNNode) {
        if root.childNode(withName: "htSlpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlpShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSlopeBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSlopeBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
