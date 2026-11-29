import SceneKit
import UIKit

/// Soft HT SoftBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQjwBlooms(on: root)
        addQjwStems(on: root)
        addQjwLeaves(on: root)
        addQjwBees(on: root)
        addQjwDew(on: root)
        addQjwGrass(on: root)
        addQjwButterfly(on: root)
        addQjwStone(on: root)
        addQjwSoil(on: root)
        addQjwCloth(on: root)
        addQjwBase(on: root)
        addQjwShadow(on: root)
        polishSoftBitMossCrestMaterials(on: root)
    }

    private static func addQjwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQjwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQjwBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQjwStems(on root: SCNNode) {
        if root.childNode(withName: "htQjwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQjwStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQjwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQjwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQjwLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQjwBees(on root: SCNNode) {
        if root.childNode(withName: "htQjwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQjwBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQjwDew(on root: SCNNode) {
        if root.childNode(withName: "htQjwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQjwDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQjwGrass(on root: SCNNode) {
        if root.childNode(withName: "htQjwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQjwGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQjwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQjwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQjwButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQjwStone(on root: SCNNode) {
        if root.childNode(withName: "htQjwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQjwStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQjwSoil(on root: SCNNode) {
        if root.childNode(withName: "htQjwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQjwSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQjwCloth(on root: SCNNode) {
        if root.childNode(withName: "htQjwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQjwCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQjwBase(on root: SCNNode) {
        if root.childNode(withName: "htQjwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQjwBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQjwShadow(on root: SCNNode) {
        if root.childNode(withName: "htQjwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQjwShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
