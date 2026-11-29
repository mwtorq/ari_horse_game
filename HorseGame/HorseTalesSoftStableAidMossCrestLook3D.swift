import SceneKit
import UIKit

/// Soft HT SoftStableAidMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableAidMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGRZBlooms(on: root)
        addGRZStems(on: root)
        addGRZLeaves(on: root)
        addGRZBees(on: root)
        addGRZDew(on: root)
        addGRZGrass(on: root)
        addGRZButterfly(on: root)
        addGRZStone(on: root)
        addGRZSoil(on: root)
        addGRZCloth(on: root)
        addGRZBase(on: root)
        addGRZShadow(on: root)
        polishSoftStableAidMossCrestMaterials(on: root)
    }

    private static func addGRZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGRZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableAidMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRZStems(on root: SCNNode) {
        if root.childNode(withName: "htGRZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableAidMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGRZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableAidMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGRZBees(on root: SCNNode) {
        if root.childNode(withName: "htGRZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableAidMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRZDew(on root: SCNNode) {
        if root.childNode(withName: "htGRZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableAidMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGRZGrass(on root: SCNNode) {
        if root.childNode(withName: "htGRZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableAidMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGRZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGRZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableAidMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRZStone(on root: SCNNode) {
        if root.childNode(withName: "htGRZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableAidMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRZSoil(on root: SCNNode) {
        if root.childNode(withName: "htGRZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStableAidMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRZCloth(on root: SCNNode) {
        if root.childNode(withName: "htGRZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStableAidMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRZBase(on root: SCNNode) {
        if root.childNode(withName: "htGRZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStableAidMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRZShadow(on root: SCNNode) {
        if root.childNode(withName: "htGRZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStableAidMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableAidMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
