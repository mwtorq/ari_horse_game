import SceneKit
import UIKit

/// Soft HT SoftPlowHarnessMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlowHarnessMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBYUBlooms(on: root)
        addBYUStems(on: root)
        addBYULeaves(on: root)
        addBYUBees(on: root)
        addBYUDew(on: root)
        addBYUGrass(on: root)
        addBYUButterfly(on: root)
        addBYUStone(on: root)
        addBYUSoil(on: root)
        addBYUCloth(on: root)
        addBYUBase(on: root)
        addBYUShadow(on: root)
        polishSoftPlowHarnessMossCrestMaterials(on: root)
    }

    private static func addBYUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBYUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlowHarnessMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYUStems(on root: SCNNode) {
        if root.childNode(withName: "htBYUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlowHarnessMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYULeaves(on root: SCNNode) {
        if root.childNode(withName: "htBYULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlowHarnessMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBYUBees(on root: SCNNode) {
        if root.childNode(withName: "htBYUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlowHarnessMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYUDew(on root: SCNNode) {
        if root.childNode(withName: "htBYUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlowHarnessMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBYUGrass(on root: SCNNode) {
        if root.childNode(withName: "htBYUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlowHarnessMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBYUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBYUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlowHarnessMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYUStone(on root: SCNNode) {
        if root.childNode(withName: "htBYUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlowHarnessMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYUSoil(on root: SCNNode) {
        if root.childNode(withName: "htBYUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPlowHarnessMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYUCloth(on root: SCNNode) {
        if root.childNode(withName: "htBYUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPlowHarnessMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYUBase(on root: SCNNode) {
        if root.childNode(withName: "htBYUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPlowHarnessMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYUShadow(on root: SCNNode) {
        if root.childNode(withName: "htBYUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPlowHarnessMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlowHarnessMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
