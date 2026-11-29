import SceneKit
import UIKit

/// Soft HT SoftBridleBrowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleBrowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHNYBlooms(on: root)
        addHNYStems(on: root)
        addHNYLeaves(on: root)
        addHNYBees(on: root)
        addHNYDew(on: root)
        addHNYGrass(on: root)
        addHNYButterfly(on: root)
        addHNYStone(on: root)
        addHNYSoil(on: root)
        addHNYCloth(on: root)
        addHNYBase(on: root)
        addHNYShadow(on: root)
        polishSoftBridleBrowMossCrestMaterials(on: root)
    }

    private static func addHNYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHNYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleBrowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNYStems(on root: SCNNode) {
        if root.childNode(withName: "htHNYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleBrowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHNYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleBrowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHNYBees(on root: SCNNode) {
        if root.childNode(withName: "htHNYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleBrowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNYDew(on root: SCNNode) {
        if root.childNode(withName: "htHNYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleBrowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHNYGrass(on root: SCNNode) {
        if root.childNode(withName: "htHNYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleBrowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHNYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHNYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleBrowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNYStone(on root: SCNNode) {
        if root.childNode(withName: "htHNYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleBrowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNYSoil(on root: SCNNode) {
        if root.childNode(withName: "htHNYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBridleBrowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNYCloth(on root: SCNNode) {
        if root.childNode(withName: "htHNYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBridleBrowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNYBase(on root: SCNNode) {
        if root.childNode(withName: "htHNYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBridleBrowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNYShadow(on root: SCNNode) {
        if root.childNode(withName: "htHNYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBridleBrowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleBrowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
