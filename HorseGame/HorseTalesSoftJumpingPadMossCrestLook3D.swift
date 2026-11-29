import SceneKit
import UIKit

/// Soft HT SoftJumpingPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpingPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBTZBlooms(on: root)
        addBTZStems(on: root)
        addBTZLeaves(on: root)
        addBTZBees(on: root)
        addBTZDew(on: root)
        addBTZGrass(on: root)
        addBTZButterfly(on: root)
        addBTZStone(on: root)
        addBTZSoil(on: root)
        addBTZCloth(on: root)
        addBTZBase(on: root)
        addBTZShadow(on: root)
        polishSoftJumpingPadMossCrestMaterials(on: root)
    }

    private static func addBTZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBTZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpingPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTZStems(on root: SCNNode) {
        if root.childNode(withName: "htBTZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpingPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBTZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpingPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBTZBees(on root: SCNNode) {
        if root.childNode(withName: "htBTZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpingPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTZDew(on root: SCNNode) {
        if root.childNode(withName: "htBTZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpingPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBTZGrass(on root: SCNNode) {
        if root.childNode(withName: "htBTZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpingPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBTZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBTZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpingPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTZStone(on root: SCNNode) {
        if root.childNode(withName: "htBTZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpingPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTZSoil(on root: SCNNode) {
        if root.childNode(withName: "htBTZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJumpingPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTZCloth(on root: SCNNode) {
        if root.childNode(withName: "htBTZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJumpingPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTZBase(on root: SCNNode) {
        if root.childNode(withName: "htBTZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJumpingPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTZShadow(on root: SCNNode) {
        if root.childNode(withName: "htBTZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJumpingPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpingPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
