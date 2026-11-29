import SceneKit
import UIKit

/// Soft HT PuddleRipple accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPuddleRippleLook3D {

    static func applyAll(on root: SCNNode) {
        addPudBlooms(on: root)
        addPudStems(on: root)
        addPudLeaves(on: root)
        addPudBees(on: root)
        addPudDew(on: root)
        addPudGrass(on: root)
        addPudButterfly(on: root)
        addPudStone(on: root)
        addPudSoil(on: root)
        addPudCloth(on: root)
        addPudBase(on: root)
        addPudShadow(on: root)
        polishPuddleRippleMaterials(on: root)
    }

    private static func addPudBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPudBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPudBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.puddleRippleBloom(index: i)
            b.position = SCNVector3(p.x + 0.55 + Float(i % 4) * 0.12, 0.04, p.z + -0.85 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPudStems(on root: SCNNode) {
        if root.childNode(withName: "htPudStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPudStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let s = GeometryKit3D.puddleRippleStem(index: i)
            s.position = SCNVector3(p.x + 0.55 + Float(i % 4) * 0.12, 0.02, p.z + -0.85 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addPudLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPudLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPudLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.puddleRippleLeaf(index: i)
            l.position = SCNVector3(p.x + 0.5 + Float(i) * 0.12, 0.07, p.z + -0.9)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPudBees(on root: SCNNode) {
        if root.childNode(withName: "htPudBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPudBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.puddleRippleBee(index: i)
            b.position = SCNVector3(p.x + 0.65 + Float(i) * 0.12, 0.12, p.z + -0.75)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPudDew(on root: SCNNode) {
        if root.childNode(withName: "htPudDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPudDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.puddleRippleDew(index: i)
            d.position = SCNVector3(p.x + 0.6000000000000001 + Float(i) * 0.08, 0.03, p.z + -0.7999999999999999)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPudGrass(on root: SCNNode) {
        if root.childNode(withName: "htPudGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPudGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.puddleRippleGrass(index: i)
            g.position = SCNVector3(p.x + 0.45000000000000007 + Float(i) * 0.1, 0.06, p.z + -0.95)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPudButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPudButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPudButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.puddleRippleButterfly(index: i)
            b.position = SCNVector3(p.x + 0.7000000000000001 + Float(i) * 0.2, 0.18, p.z + -0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPudStone(on root: SCNNode) {
        if root.childNode(withName: "htPudStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPudStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.puddleRippleStone(index: i)
            st.position = SCNVector3(p.x + 0.4 + Float(i) * 0.18, 0.05, p.z + -0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPudSoil(on root: SCNNode) {
        if root.childNode(withName: "htPudSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPudSoil"
        let p = WorldCoords3D.place(.lawn)
        let so = GeometryKit3D.puddleRippleSoil()
        so.position = SCNVector3(p.x + 0.7000000000000001, 0.03, p.z + -0.7999999999999999)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addPudCloth(on root: SCNNode) {
        if root.childNode(withName: "htPudCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPudCloth"
        let p = WorldCoords3D.place(.lawn)
        let c = GeometryKit3D.puddleRippleCloth()
        c.position = SCNVector3(p.x + 0.7000000000000001, 0.04, p.z + -0.7999999999999999)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addPudBase(on root: SCNNode) {
        if root.childNode(withName: "htPudBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPudBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.puddleRippleBase()
        b.position = SCNVector3(p.x + 0.7000000000000001, 0.01, p.z + -0.7999999999999999)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addPudShadow(on root: SCNNode) {
        if root.childNode(withName: "htPudShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPudShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.puddleRippleShadow()
        sh.position = SCNVector3(p.x + 0.7000000000000001, 0.005, p.z + -0.7999999999999999)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishPuddleRippleMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
