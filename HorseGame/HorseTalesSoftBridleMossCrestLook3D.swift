import SceneKit
import UIKit

/// Soft HT SoftBridleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOjwBlooms(on: root)
        addOjwStems(on: root)
        addOjwLeaves(on: root)
        addOjwBees(on: root)
        addOjwDew(on: root)
        addOjwGrass(on: root)
        addOjwButterfly(on: root)
        addOjwStone(on: root)
        addOjwSoil(on: root)
        addOjwCloth(on: root)
        addOjwBase(on: root)
        addOjwShadow(on: root)
        polishSoftBridleMossCrestMaterials(on: root)
    }

    private static func addOjwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOjwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOjwBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOjwStems(on root: SCNNode) {
        if root.childNode(withName: "htOjwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOjwStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOjwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOjwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOjwLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOjwBees(on root: SCNNode) {
        if root.childNode(withName: "htOjwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOjwBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOjwDew(on root: SCNNode) {
        if root.childNode(withName: "htOjwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOjwDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOjwGrass(on root: SCNNode) {
        if root.childNode(withName: "htOjwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOjwGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOjwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOjwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOjwButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOjwStone(on root: SCNNode) {
        if root.childNode(withName: "htOjwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOjwStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOjwSoil(on root: SCNNode) {
        if root.childNode(withName: "htOjwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOjwSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBridleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOjwCloth(on root: SCNNode) {
        if root.childNode(withName: "htOjwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOjwCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBridleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOjwBase(on root: SCNNode) {
        if root.childNode(withName: "htOjwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOjwBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBridleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOjwShadow(on root: SCNNode) {
        if root.childNode(withName: "htOjwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOjwShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBridleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
