import SceneKit
import UIKit

/// Soft HT SoftJumpStandardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpStandardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXquBlooms(on: root)
        addXquStems(on: root)
        addXquLeaves(on: root)
        addXquBees(on: root)
        addXquDew(on: root)
        addXquGrass(on: root)
        addXquButterfly(on: root)
        addXquStone(on: root)
        addXquSoil(on: root)
        addXquCloth(on: root)
        addXquBase(on: root)
        addXquShadow(on: root)
        polishSoftJumpStandardMossCrestMaterials(on: root)
    }

    private static func addXquBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXquBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXquBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpStandardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXquStems(on root: SCNNode) {
        if root.childNode(withName: "htXquStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXquStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpStandardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXquLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXquLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXquLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpStandardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXquBees(on root: SCNNode) {
        if root.childNode(withName: "htXquBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXquBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpStandardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXquDew(on root: SCNNode) {
        if root.childNode(withName: "htXquDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXquDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpStandardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXquGrass(on root: SCNNode) {
        if root.childNode(withName: "htXquGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXquGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpStandardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXquButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXquButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXquButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpStandardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXquStone(on root: SCNNode) {
        if root.childNode(withName: "htXquStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXquStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpStandardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXquSoil(on root: SCNNode) {
        if root.childNode(withName: "htXquSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXquSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJumpStandardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXquCloth(on root: SCNNode) {
        if root.childNode(withName: "htXquCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXquCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJumpStandardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXquBase(on root: SCNNode) {
        if root.childNode(withName: "htXquBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXquBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJumpStandardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXquShadow(on root: SCNNode) {
        if root.childNode(withName: "htXquShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXquShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJumpStandardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpStandardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
