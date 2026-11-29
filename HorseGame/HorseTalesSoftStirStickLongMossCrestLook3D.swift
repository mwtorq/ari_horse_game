import SceneKit
import UIKit

/// Soft HT SoftStirStickLongMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirStickLongMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDIHBlooms(on: root)
        addDIHStems(on: root)
        addDIHLeaves(on: root)
        addDIHBees(on: root)
        addDIHDew(on: root)
        addDIHGrass(on: root)
        addDIHButterfly(on: root)
        addDIHStone(on: root)
        addDIHSoil(on: root)
        addDIHCloth(on: root)
        addDIHBase(on: root)
        addDIHShadow(on: root)
        polishSoftStirStickLongMossCrestMaterials(on: root)
    }

    private static func addDIHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDIHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirStickLongMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIHStems(on root: SCNNode) {
        if root.childNode(withName: "htDIHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirStickLongMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDIHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirStickLongMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDIHBees(on root: SCNNode) {
        if root.childNode(withName: "htDIHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirStickLongMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIHDew(on root: SCNNode) {
        if root.childNode(withName: "htDIHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirStickLongMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDIHGrass(on root: SCNNode) {
        if root.childNode(withName: "htDIHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirStickLongMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDIHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDIHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirStickLongMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIHStone(on root: SCNNode) {
        if root.childNode(withName: "htDIHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirStickLongMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIHSoil(on root: SCNNode) {
        if root.childNode(withName: "htDIHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStirStickLongMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIHCloth(on root: SCNNode) {
        if root.childNode(withName: "htDIHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStirStickLongMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIHBase(on root: SCNNode) {
        if root.childNode(withName: "htDIHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStirStickLongMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIHShadow(on root: SCNNode) {
        if root.childNode(withName: "htDIHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStirStickLongMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirStickLongMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
