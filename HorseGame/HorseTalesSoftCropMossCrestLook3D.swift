import SceneKit
import UIKit

/// Soft HT SoftCropMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWjwBlooms(on: root)
        addWjwStems(on: root)
        addWjwLeaves(on: root)
        addWjwBees(on: root)
        addWjwDew(on: root)
        addWjwGrass(on: root)
        addWjwButterfly(on: root)
        addWjwStone(on: root)
        addWjwSoil(on: root)
        addWjwCloth(on: root)
        addWjwBase(on: root)
        addWjwShadow(on: root)
        polishSoftCropMossCrestMaterials(on: root)
    }

    private static func addWjwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWjwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWjwBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWjwStems(on root: SCNNode) {
        if root.childNode(withName: "htWjwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWjwStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWjwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWjwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWjwLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWjwBees(on root: SCNNode) {
        if root.childNode(withName: "htWjwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWjwBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWjwDew(on root: SCNNode) {
        if root.childNode(withName: "htWjwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWjwDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWjwGrass(on root: SCNNode) {
        if root.childNode(withName: "htWjwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWjwGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWjwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWjwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWjwButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWjwStone(on root: SCNNode) {
        if root.childNode(withName: "htWjwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWjwStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWjwSoil(on root: SCNNode) {
        if root.childNode(withName: "htWjwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWjwSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCropMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWjwCloth(on root: SCNNode) {
        if root.childNode(withName: "htWjwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWjwCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCropMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWjwBase(on root: SCNNode) {
        if root.childNode(withName: "htWjwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWjwBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCropMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWjwShadow(on root: SCNNode) {
        if root.childNode(withName: "htWjwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWjwShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCropMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
