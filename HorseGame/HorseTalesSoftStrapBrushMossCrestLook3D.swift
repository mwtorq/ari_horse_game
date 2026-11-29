import SceneKit
import UIKit

/// Soft HT SoftStrapBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrapBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKNOBlooms(on: root)
        addKNOStems(on: root)
        addKNOLeaves(on: root)
        addKNOBees(on: root)
        addKNODew(on: root)
        addKNOGrass(on: root)
        addKNOButterfly(on: root)
        addKNOStone(on: root)
        addKNOSoil(on: root)
        addKNOCloth(on: root)
        addKNOBase(on: root)
        addKNOShadow(on: root)
        polishSoftStrapBrushMossCrestMaterials(on: root)
    }

    private static func addKNOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKNOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrapBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNOStems(on root: SCNNode) {
        if root.childNode(withName: "htKNOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrapBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKNOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrapBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKNOBees(on root: SCNNode) {
        if root.childNode(withName: "htKNOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrapBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNODew(on root: SCNNode) {
        if root.childNode(withName: "htKNODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrapBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKNOGrass(on root: SCNNode) {
        if root.childNode(withName: "htKNOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrapBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKNOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKNOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrapBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNOStone(on root: SCNNode) {
        if root.childNode(withName: "htKNOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrapBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNOSoil(on root: SCNNode) {
        if root.childNode(withName: "htKNOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStrapBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNOCloth(on root: SCNNode) {
        if root.childNode(withName: "htKNOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStrapBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNOBase(on root: SCNNode) {
        if root.childNode(withName: "htKNOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStrapBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNOShadow(on root: SCNNode) {
        if root.childNode(withName: "htKNOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStrapBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrapBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
