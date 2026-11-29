import SceneKit
import UIKit

/// Soft HT SoftRotaryGroundMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRotaryGroundMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEJWBlooms(on: root)
        addEJWStems(on: root)
        addEJWLeaves(on: root)
        addEJWBees(on: root)
        addEJWDew(on: root)
        addEJWGrass(on: root)
        addEJWButterfly(on: root)
        addEJWStone(on: root)
        addEJWSoil(on: root)
        addEJWCloth(on: root)
        addEJWBase(on: root)
        addEJWShadow(on: root)
        polishSoftRotaryGroundMossCrestMaterials(on: root)
    }

    private static func addEJWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEJWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRotaryGroundMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJWStems(on root: SCNNode) {
        if root.childNode(withName: "htEJWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRotaryGroundMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEJWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRotaryGroundMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEJWBees(on root: SCNNode) {
        if root.childNode(withName: "htEJWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRotaryGroundMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJWDew(on root: SCNNode) {
        if root.childNode(withName: "htEJWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRotaryGroundMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEJWGrass(on root: SCNNode) {
        if root.childNode(withName: "htEJWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRotaryGroundMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEJWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEJWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRotaryGroundMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJWStone(on root: SCNNode) {
        if root.childNode(withName: "htEJWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRotaryGroundMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJWSoil(on root: SCNNode) {
        if root.childNode(withName: "htEJWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRotaryGroundMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJWCloth(on root: SCNNode) {
        if root.childNode(withName: "htEJWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRotaryGroundMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJWBase(on root: SCNNode) {
        if root.childNode(withName: "htEJWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRotaryGroundMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJWShadow(on root: SCNNode) {
        if root.childNode(withName: "htEJWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRotaryGroundMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRotaryGroundMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
