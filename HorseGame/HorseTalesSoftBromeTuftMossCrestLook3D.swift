import SceneKit
import UIKit

/// Soft HT SoftBromeTuftMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBromeTuftMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSbzBlooms(on: root)
        addSbzStems(on: root)
        addSbzLeaves(on: root)
        addSbzBees(on: root)
        addSbzDew(on: root)
        addSbzGrass(on: root)
        addSbzButterfly(on: root)
        addSbzStone(on: root)
        addSbzSoil(on: root)
        addSbzCloth(on: root)
        addSbzBase(on: root)
        addSbzShadow(on: root)
        polishSoftBromeTuftMossCrestMaterials(on: root)
    }

    private static func addSbzBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSbzBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbzBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBromeTuftMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbzStems(on root: SCNNode) {
        if root.childNode(withName: "htSbzStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbzStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBromeTuftMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSbzLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSbzLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbzLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBromeTuftMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSbzBees(on root: SCNNode) {
        if root.childNode(withName: "htSbzBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbzBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBromeTuftMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbzDew(on root: SCNNode) {
        if root.childNode(withName: "htSbzDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbzDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBromeTuftMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSbzGrass(on root: SCNNode) {
        if root.childNode(withName: "htSbzGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbzGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBromeTuftMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSbzButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSbzButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbzButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBromeTuftMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbzStone(on root: SCNNode) {
        if root.childNode(withName: "htSbzStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbzStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBromeTuftMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSbzSoil(on root: SCNNode) {
        if root.childNode(withName: "htSbzSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbzSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBromeTuftMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbzCloth(on root: SCNNode) {
        if root.childNode(withName: "htSbzCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbzCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBromeTuftMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbzBase(on root: SCNNode) {
        if root.childNode(withName: "htSbzBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbzBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBromeTuftMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbzShadow(on root: SCNNode) {
        if root.childNode(withName: "htSbzShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbzShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBromeTuftMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBromeTuftMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
