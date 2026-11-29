import SceneKit
import UIKit

/// Soft HT SoftGreaseGunMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGreaseGunMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCQQBlooms(on: root)
        addCQQStems(on: root)
        addCQQLeaves(on: root)
        addCQQBees(on: root)
        addCQQDew(on: root)
        addCQQGrass(on: root)
        addCQQButterfly(on: root)
        addCQQStone(on: root)
        addCQQSoil(on: root)
        addCQQCloth(on: root)
        addCQQBase(on: root)
        addCQQShadow(on: root)
        polishSoftGreaseGunMossCrestMaterials(on: root)
    }

    private static func addCQQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCQQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGreaseGunMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQQStems(on root: SCNNode) {
        if root.childNode(withName: "htCQQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGreaseGunMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCQQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGreaseGunMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCQQBees(on root: SCNNode) {
        if root.childNode(withName: "htCQQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGreaseGunMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQQDew(on root: SCNNode) {
        if root.childNode(withName: "htCQQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGreaseGunMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCQQGrass(on root: SCNNode) {
        if root.childNode(withName: "htCQQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGreaseGunMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCQQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCQQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGreaseGunMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQQStone(on root: SCNNode) {
        if root.childNode(withName: "htCQQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGreaseGunMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQQSoil(on root: SCNNode) {
        if root.childNode(withName: "htCQQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGreaseGunMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQQCloth(on root: SCNNode) {
        if root.childNode(withName: "htCQQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGreaseGunMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQQBase(on root: SCNNode) {
        if root.childNode(withName: "htCQQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGreaseGunMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQQShadow(on root: SCNNode) {
        if root.childNode(withName: "htCQQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGreaseGunMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGreaseGunMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
