import SceneKit
import UIKit

/// Soft HT SoftJacketPressMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJacketPressMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIJQBlooms(on: root)
        addIJQStems(on: root)
        addIJQLeaves(on: root)
        addIJQBees(on: root)
        addIJQDew(on: root)
        addIJQGrass(on: root)
        addIJQButterfly(on: root)
        addIJQStone(on: root)
        addIJQSoil(on: root)
        addIJQCloth(on: root)
        addIJQBase(on: root)
        addIJQShadow(on: root)
        polishSoftJacketPressMossCrestMaterials(on: root)
    }

    private static func addIJQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIJQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softJacketPressMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJQStems(on root: SCNNode) {
        if root.childNode(withName: "htIJQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softJacketPressMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIJQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softJacketPressMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIJQBees(on root: SCNNode) {
        if root.childNode(withName: "htIJQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softJacketPressMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJQDew(on root: SCNNode) {
        if root.childNode(withName: "htIJQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softJacketPressMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIJQGrass(on root: SCNNode) {
        if root.childNode(withName: "htIJQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softJacketPressMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIJQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIJQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softJacketPressMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJQStone(on root: SCNNode) {
        if root.childNode(withName: "htIJQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softJacketPressMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJQSoil(on root: SCNNode) {
        if root.childNode(withName: "htIJQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJacketPressMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJQCloth(on root: SCNNode) {
        if root.childNode(withName: "htIJQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJacketPressMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJQBase(on root: SCNNode) {
        if root.childNode(withName: "htIJQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJacketPressMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJQShadow(on root: SCNNode) {
        if root.childNode(withName: "htIJQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJacketPressMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJacketPressMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
