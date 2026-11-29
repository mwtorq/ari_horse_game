import SceneKit
import UIKit

/// Soft HT SoftStarlightMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarlightMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYoyBlooms(on: root)
        addYoyStems(on: root)
        addYoyLeaves(on: root)
        addYoyBees(on: root)
        addYoyDew(on: root)
        addYoyGrass(on: root)
        addYoyButterfly(on: root)
        addYoyStone(on: root)
        addYoySoil(on: root)
        addYoyCloth(on: root)
        addYoyBase(on: root)
        addYoyShadow(on: root)
        polishSoftStarlightMossCrestMaterials(on: root)
    }

    private static func addYoyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYoyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYoyBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarlightMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYoyStems(on root: SCNNode) {
        if root.childNode(withName: "htYoyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYoyStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarlightMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYoyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYoyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYoyLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarlightMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYoyBees(on root: SCNNode) {
        if root.childNode(withName: "htYoyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYoyBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarlightMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYoyDew(on root: SCNNode) {
        if root.childNode(withName: "htYoyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYoyDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarlightMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYoyGrass(on root: SCNNode) {
        if root.childNode(withName: "htYoyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYoyGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarlightMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYoyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYoyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYoyButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarlightMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYoyStone(on root: SCNNode) {
        if root.childNode(withName: "htYoyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYoyStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarlightMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYoySoil(on root: SCNNode) {
        if root.childNode(withName: "htYoySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYoySoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStarlightMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYoyCloth(on root: SCNNode) {
        if root.childNode(withName: "htYoyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYoyCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStarlightMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYoyBase(on root: SCNNode) {
        if root.childNode(withName: "htYoyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYoyBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStarlightMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYoyShadow(on root: SCNNode) {
        if root.childNode(withName: "htYoyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYoyShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStarlightMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarlightMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
