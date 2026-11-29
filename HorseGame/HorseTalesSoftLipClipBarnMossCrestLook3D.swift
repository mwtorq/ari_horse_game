import SceneKit
import UIKit

/// Soft HT SoftLipClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLipClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKLWBlooms(on: root)
        addKLWStems(on: root)
        addKLWLeaves(on: root)
        addKLWBees(on: root)
        addKLWDew(on: root)
        addKLWGrass(on: root)
        addKLWButterfly(on: root)
        addKLWStone(on: root)
        addKLWSoil(on: root)
        addKLWCloth(on: root)
        addKLWBase(on: root)
        addKLWShadow(on: root)
        polishSoftLipClipBarnMossCrestMaterials(on: root)
    }

    private static func addKLWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKLWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLipClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLWStems(on root: SCNNode) {
        if root.childNode(withName: "htKLWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLipClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKLWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLipClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKLWBees(on root: SCNNode) {
        if root.childNode(withName: "htKLWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLipClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLWDew(on root: SCNNode) {
        if root.childNode(withName: "htKLWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLipClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKLWGrass(on root: SCNNode) {
        if root.childNode(withName: "htKLWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLipClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKLWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKLWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLipClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLWStone(on root: SCNNode) {
        if root.childNode(withName: "htKLWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLipClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLWSoil(on root: SCNNode) {
        if root.childNode(withName: "htKLWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLipClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLWCloth(on root: SCNNode) {
        if root.childNode(withName: "htKLWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLipClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLWBase(on root: SCNNode) {
        if root.childNode(withName: "htKLWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLipClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLWShadow(on root: SCNNode) {
        if root.childNode(withName: "htKLWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLipClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLipClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
