import SceneKit
import UIKit

/// Soft HT SoftTarragonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTarragonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXekBlooms(on: root)
        addXekStems(on: root)
        addXekLeaves(on: root)
        addXekBees(on: root)
        addXekDew(on: root)
        addXekGrass(on: root)
        addXekButterfly(on: root)
        addXekStone(on: root)
        addXekSoil(on: root)
        addXekCloth(on: root)
        addXekBase(on: root)
        addXekShadow(on: root)
        polishSoftTarragonMossCrestMaterials(on: root)
    }

    private static func addXekBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXekBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXekBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTarragonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXekStems(on root: SCNNode) {
        if root.childNode(withName: "htXekStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXekStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTarragonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXekLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXekLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXekLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTarragonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXekBees(on root: SCNNode) {
        if root.childNode(withName: "htXekBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXekBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTarragonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXekDew(on root: SCNNode) {
        if root.childNode(withName: "htXekDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXekDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTarragonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXekGrass(on root: SCNNode) {
        if root.childNode(withName: "htXekGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXekGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTarragonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXekButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXekButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXekButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTarragonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXekStone(on root: SCNNode) {
        if root.childNode(withName: "htXekStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXekStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTarragonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXekSoil(on root: SCNNode) {
        if root.childNode(withName: "htXekSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXekSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTarragonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXekCloth(on root: SCNNode) {
        if root.childNode(withName: "htXekCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXekCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTarragonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXekBase(on root: SCNNode) {
        if root.childNode(withName: "htXekBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXekBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTarragonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXekShadow(on root: SCNNode) {
        if root.childNode(withName: "htXekShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXekShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTarragonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTarragonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
