import SceneKit
import UIKit

/// Soft HT SoftBayberryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBayberryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZlwBlooms(on: root)
        addZlwStems(on: root)
        addZlwLeaves(on: root)
        addZlwBees(on: root)
        addZlwDew(on: root)
        addZlwGrass(on: root)
        addZlwButterfly(on: root)
        addZlwStone(on: root)
        addZlwSoil(on: root)
        addZlwCloth(on: root)
        addZlwBase(on: root)
        addZlwShadow(on: root)
        polishSoftBayberryMossCrestMaterials(on: root)
    }

    private static func addZlwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZlwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZlwBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBayberryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZlwStems(on root: SCNNode) {
        if root.childNode(withName: "htZlwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZlwStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBayberryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZlwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZlwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZlwLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBayberryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZlwBees(on root: SCNNode) {
        if root.childNode(withName: "htZlwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZlwBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBayberryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZlwDew(on root: SCNNode) {
        if root.childNode(withName: "htZlwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZlwDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBayberryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZlwGrass(on root: SCNNode) {
        if root.childNode(withName: "htZlwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZlwGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBayberryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZlwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZlwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZlwButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBayberryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZlwStone(on root: SCNNode) {
        if root.childNode(withName: "htZlwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZlwStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBayberryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZlwSoil(on root: SCNNode) {
        if root.childNode(withName: "htZlwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZlwSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBayberryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZlwCloth(on root: SCNNode) {
        if root.childNode(withName: "htZlwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZlwCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBayberryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZlwBase(on root: SCNNode) {
        if root.childNode(withName: "htZlwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZlwBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBayberryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZlwShadow(on root: SCNNode) {
        if root.childNode(withName: "htZlwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZlwShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBayberryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBayberryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
