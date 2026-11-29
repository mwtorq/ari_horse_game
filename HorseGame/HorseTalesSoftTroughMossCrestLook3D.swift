import SceneKit
import UIKit

/// Soft HT SoftTroughMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTroughMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEbwBlooms(on: root)
        addEbwStems(on: root)
        addEbwLeaves(on: root)
        addEbwBees(on: root)
        addEbwDew(on: root)
        addEbwGrass(on: root)
        addEbwButterfly(on: root)
        addEbwStone(on: root)
        addEbwSoil(on: root)
        addEbwCloth(on: root)
        addEbwBase(on: root)
        addEbwShadow(on: root)
        polishSoftTroughMossCrestMaterials(on: root)
    }

    private static func addEbwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEbwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbwBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softTroughMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEbwStems(on root: SCNNode) {
        if root.childNode(withName: "htEbwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbwStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softTroughMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEbwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEbwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbwLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softTroughMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEbwBees(on root: SCNNode) {
        if root.childNode(withName: "htEbwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbwBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softTroughMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEbwDew(on root: SCNNode) {
        if root.childNode(withName: "htEbwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbwDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softTroughMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEbwGrass(on root: SCNNode) {
        if root.childNode(withName: "htEbwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbwGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softTroughMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEbwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEbwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbwButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softTroughMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEbwStone(on root: SCNNode) {
        if root.childNode(withName: "htEbwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbwStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softTroughMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEbwSoil(on root: SCNNode) {
        if root.childNode(withName: "htEbwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbwSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTroughMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEbwCloth(on root: SCNNode) {
        if root.childNode(withName: "htEbwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbwCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTroughMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEbwBase(on root: SCNNode) {
        if root.childNode(withName: "htEbwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbwBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTroughMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEbwShadow(on root: SCNNode) {
        if root.childNode(withName: "htEbwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbwShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTroughMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTroughMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
