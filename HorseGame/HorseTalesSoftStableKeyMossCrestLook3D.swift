import SceneKit
import UIKit

/// Soft HT SoftStableKeyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableKeyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGRUBlooms(on: root)
        addGRUStems(on: root)
        addGRULeaves(on: root)
        addGRUBees(on: root)
        addGRUDew(on: root)
        addGRUGrass(on: root)
        addGRUButterfly(on: root)
        addGRUStone(on: root)
        addGRUSoil(on: root)
        addGRUCloth(on: root)
        addGRUBase(on: root)
        addGRUShadow(on: root)
        polishSoftStableKeyMossCrestMaterials(on: root)
    }

    private static func addGRUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGRUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableKeyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRUStems(on root: SCNNode) {
        if root.childNode(withName: "htGRUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableKeyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRULeaves(on root: SCNNode) {
        if root.childNode(withName: "htGRULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableKeyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGRUBees(on root: SCNNode) {
        if root.childNode(withName: "htGRUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableKeyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRUDew(on root: SCNNode) {
        if root.childNode(withName: "htGRUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableKeyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGRUGrass(on root: SCNNode) {
        if root.childNode(withName: "htGRUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableKeyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGRUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGRUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableKeyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRUStone(on root: SCNNode) {
        if root.childNode(withName: "htGRUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableKeyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRUSoil(on root: SCNNode) {
        if root.childNode(withName: "htGRUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStableKeyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRUCloth(on root: SCNNode) {
        if root.childNode(withName: "htGRUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStableKeyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRUBase(on root: SCNNode) {
        if root.childNode(withName: "htGRUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStableKeyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRUShadow(on root: SCNNode) {
        if root.childNode(withName: "htGRUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStableKeyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableKeyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
