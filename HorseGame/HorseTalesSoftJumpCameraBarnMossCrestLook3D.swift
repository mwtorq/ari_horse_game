import SceneKit
import UIKit

/// Soft HT SoftJumpCameraBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpCameraBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHEZBlooms(on: root)
        addHEZStems(on: root)
        addHEZLeaves(on: root)
        addHEZBees(on: root)
        addHEZDew(on: root)
        addHEZGrass(on: root)
        addHEZButterfly(on: root)
        addHEZStone(on: root)
        addHEZSoil(on: root)
        addHEZCloth(on: root)
        addHEZBase(on: root)
        addHEZShadow(on: root)
        polishSoftJumpCameraBarnMossCrestMaterials(on: root)
    }

    private static func addHEZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHEZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpCameraBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEZStems(on root: SCNNode) {
        if root.childNode(withName: "htHEZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpCameraBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHEZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpCameraBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHEZBees(on root: SCNNode) {
        if root.childNode(withName: "htHEZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpCameraBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEZDew(on root: SCNNode) {
        if root.childNode(withName: "htHEZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpCameraBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHEZGrass(on root: SCNNode) {
        if root.childNode(withName: "htHEZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpCameraBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHEZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHEZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpCameraBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEZStone(on root: SCNNode) {
        if root.childNode(withName: "htHEZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpCameraBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEZSoil(on root: SCNNode) {
        if root.childNode(withName: "htHEZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJumpCameraBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEZCloth(on root: SCNNode) {
        if root.childNode(withName: "htHEZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJumpCameraBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEZBase(on root: SCNNode) {
        if root.childNode(withName: "htHEZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJumpCameraBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEZShadow(on root: SCNNode) {
        if root.childNode(withName: "htHEZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJumpCameraBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpCameraBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
