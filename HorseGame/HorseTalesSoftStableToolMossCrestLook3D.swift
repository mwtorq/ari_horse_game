import SceneKit
import UIKit

/// Soft HT SoftStableToolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableToolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGRLBlooms(on: root)
        addGRLStems(on: root)
        addGRLLeaves(on: root)
        addGRLBees(on: root)
        addGRLDew(on: root)
        addGRLGrass(on: root)
        addGRLButterfly(on: root)
        addGRLStone(on: root)
        addGRLSoil(on: root)
        addGRLCloth(on: root)
        addGRLBase(on: root)
        addGRLShadow(on: root)
        polishSoftStableToolMossCrestMaterials(on: root)
    }

    private static func addGRLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGRLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableToolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRLStems(on root: SCNNode) {
        if root.childNode(withName: "htGRLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableToolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGRLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableToolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGRLBees(on root: SCNNode) {
        if root.childNode(withName: "htGRLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableToolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRLDew(on root: SCNNode) {
        if root.childNode(withName: "htGRLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableToolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGRLGrass(on root: SCNNode) {
        if root.childNode(withName: "htGRLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableToolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGRLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGRLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableToolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRLStone(on root: SCNNode) {
        if root.childNode(withName: "htGRLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableToolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRLSoil(on root: SCNNode) {
        if root.childNode(withName: "htGRLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStableToolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRLCloth(on root: SCNNode) {
        if root.childNode(withName: "htGRLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStableToolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRLBase(on root: SCNNode) {
        if root.childNode(withName: "htGRLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStableToolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRLShadow(on root: SCNNode) {
        if root.childNode(withName: "htGRLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStableToolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableToolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
