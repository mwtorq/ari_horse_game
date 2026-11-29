import SceneKit
import UIKit

/// Soft HT SoftTextureAdditiveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTextureAdditiveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEQKBlooms(on: root)
        addEQKStems(on: root)
        addEQKLeaves(on: root)
        addEQKBees(on: root)
        addEQKDew(on: root)
        addEQKGrass(on: root)
        addEQKButterfly(on: root)
        addEQKStone(on: root)
        addEQKSoil(on: root)
        addEQKCloth(on: root)
        addEQKBase(on: root)
        addEQKShadow(on: root)
        polishSoftTextureAdditiveMossCrestMaterials(on: root)
    }

    private static func addEQKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEQKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTextureAdditiveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQKStems(on root: SCNNode) {
        if root.childNode(withName: "htEQKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTextureAdditiveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEQKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTextureAdditiveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEQKBees(on root: SCNNode) {
        if root.childNode(withName: "htEQKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTextureAdditiveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQKDew(on root: SCNNode) {
        if root.childNode(withName: "htEQKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTextureAdditiveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEQKGrass(on root: SCNNode) {
        if root.childNode(withName: "htEQKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTextureAdditiveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEQKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEQKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTextureAdditiveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQKStone(on root: SCNNode) {
        if root.childNode(withName: "htEQKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTextureAdditiveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQKSoil(on root: SCNNode) {
        if root.childNode(withName: "htEQKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTextureAdditiveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQKCloth(on root: SCNNode) {
        if root.childNode(withName: "htEQKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTextureAdditiveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQKBase(on root: SCNNode) {
        if root.childNode(withName: "htEQKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTextureAdditiveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQKShadow(on root: SCNNode) {
        if root.childNode(withName: "htEQKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTextureAdditiveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTextureAdditiveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
