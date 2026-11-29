import SceneKit
import UIKit

/// Soft HT SoftWhiteboardShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWhiteboardShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGBLBlooms(on: root)
        addGBLStems(on: root)
        addGBLLeaves(on: root)
        addGBLBees(on: root)
        addGBLDew(on: root)
        addGBLGrass(on: root)
        addGBLButterfly(on: root)
        addGBLStone(on: root)
        addGBLSoil(on: root)
        addGBLCloth(on: root)
        addGBLBase(on: root)
        addGBLShadow(on: root)
        polishSoftWhiteboardShowMossCrestMaterials(on: root)
    }

    private static func addGBLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGBLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWhiteboardShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBLStems(on root: SCNNode) {
        if root.childNode(withName: "htGBLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWhiteboardShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGBLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWhiteboardShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGBLBees(on root: SCNNode) {
        if root.childNode(withName: "htGBLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWhiteboardShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBLDew(on root: SCNNode) {
        if root.childNode(withName: "htGBLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWhiteboardShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGBLGrass(on root: SCNNode) {
        if root.childNode(withName: "htGBLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWhiteboardShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGBLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGBLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWhiteboardShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBLStone(on root: SCNNode) {
        if root.childNode(withName: "htGBLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWhiteboardShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBLSoil(on root: SCNNode) {
        if root.childNode(withName: "htGBLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWhiteboardShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBLCloth(on root: SCNNode) {
        if root.childNode(withName: "htGBLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWhiteboardShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBLBase(on root: SCNNode) {
        if root.childNode(withName: "htGBLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWhiteboardShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBLShadow(on root: SCNNode) {
        if root.childNode(withName: "htGBLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWhiteboardShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWhiteboardShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
