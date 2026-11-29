import SceneKit
import UIKit

/// Soft HT SoftChiveClumpMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChiveClumpMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTekBlooms(on: root)
        addTekStems(on: root)
        addTekLeaves(on: root)
        addTekBees(on: root)
        addTekDew(on: root)
        addTekGrass(on: root)
        addTekButterfly(on: root)
        addTekStone(on: root)
        addTekSoil(on: root)
        addTekCloth(on: root)
        addTekBase(on: root)
        addTekShadow(on: root)
        polishSoftChiveClumpMossCrestMaterials(on: root)
    }

    private static func addTekBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTekBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTekBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softChiveClumpMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTekStems(on root: SCNNode) {
        if root.childNode(withName: "htTekStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTekStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softChiveClumpMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTekLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTekLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTekLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softChiveClumpMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTekBees(on root: SCNNode) {
        if root.childNode(withName: "htTekBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTekBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softChiveClumpMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTekDew(on root: SCNNode) {
        if root.childNode(withName: "htTekDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTekDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softChiveClumpMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTekGrass(on root: SCNNode) {
        if root.childNode(withName: "htTekGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTekGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softChiveClumpMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTekButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTekButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTekButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softChiveClumpMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTekStone(on root: SCNNode) {
        if root.childNode(withName: "htTekStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTekStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softChiveClumpMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTekSoil(on root: SCNNode) {
        if root.childNode(withName: "htTekSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTekSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChiveClumpMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTekCloth(on root: SCNNode) {
        if root.childNode(withName: "htTekCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTekCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChiveClumpMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTekBase(on root: SCNNode) {
        if root.childNode(withName: "htTekBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTekBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChiveClumpMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTekShadow(on root: SCNNode) {
        if root.childNode(withName: "htTekShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTekShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChiveClumpMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChiveClumpMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
