import SceneKit
import UIKit

/// Soft HT SoftTinSnipsMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTinSnipsMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCWUBlooms(on: root)
        addCWUStems(on: root)
        addCWULeaves(on: root)
        addCWUBees(on: root)
        addCWUDew(on: root)
        addCWUGrass(on: root)
        addCWUButterfly(on: root)
        addCWUStone(on: root)
        addCWUSoil(on: root)
        addCWUCloth(on: root)
        addCWUBase(on: root)
        addCWUShadow(on: root)
        polishSoftTinSnipsMossCrestMaterials(on: root)
    }

    private static func addCWUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCWUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTinSnipsMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWUStems(on root: SCNNode) {
        if root.childNode(withName: "htCWUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTinSnipsMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWULeaves(on root: SCNNode) {
        if root.childNode(withName: "htCWULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTinSnipsMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCWUBees(on root: SCNNode) {
        if root.childNode(withName: "htCWUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTinSnipsMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWUDew(on root: SCNNode) {
        if root.childNode(withName: "htCWUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTinSnipsMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCWUGrass(on root: SCNNode) {
        if root.childNode(withName: "htCWUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTinSnipsMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCWUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCWUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTinSnipsMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWUStone(on root: SCNNode) {
        if root.childNode(withName: "htCWUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTinSnipsMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWUSoil(on root: SCNNode) {
        if root.childNode(withName: "htCWUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTinSnipsMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWUCloth(on root: SCNNode) {
        if root.childNode(withName: "htCWUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTinSnipsMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWUBase(on root: SCNNode) {
        if root.childNode(withName: "htCWUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTinSnipsMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWUShadow(on root: SCNNode) {
        if root.childNode(withName: "htCWUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTinSnipsMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTinSnipsMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
