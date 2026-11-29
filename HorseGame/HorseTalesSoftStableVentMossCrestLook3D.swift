import SceneKit
import UIKit

/// Soft HT SoftStableVentMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableVentMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGSTBlooms(on: root)
        addGSTStems(on: root)
        addGSTLeaves(on: root)
        addGSTBees(on: root)
        addGSTDew(on: root)
        addGSTGrass(on: root)
        addGSTButterfly(on: root)
        addGSTStone(on: root)
        addGSTSoil(on: root)
        addGSTCloth(on: root)
        addGSTBase(on: root)
        addGSTShadow(on: root)
        polishSoftStableVentMossCrestMaterials(on: root)
    }

    private static func addGSTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGSTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableVentMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSTStems(on root: SCNNode) {
        if root.childNode(withName: "htGSTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableVentMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGSTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableVentMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGSTBees(on root: SCNNode) {
        if root.childNode(withName: "htGSTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableVentMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSTDew(on root: SCNNode) {
        if root.childNode(withName: "htGSTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableVentMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGSTGrass(on root: SCNNode) {
        if root.childNode(withName: "htGSTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableVentMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGSTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGSTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableVentMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSTStone(on root: SCNNode) {
        if root.childNode(withName: "htGSTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableVentMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSTSoil(on root: SCNNode) {
        if root.childNode(withName: "htGSTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStableVentMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSTCloth(on root: SCNNode) {
        if root.childNode(withName: "htGSTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStableVentMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSTBase(on root: SCNNode) {
        if root.childNode(withName: "htGSTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStableVentMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSTShadow(on root: SCNNode) {
        if root.childNode(withName: "htGSTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStableVentMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableVentMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
