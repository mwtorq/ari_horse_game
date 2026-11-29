import SceneKit
import UIKit

/// Soft HT SoftManureLoaderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManureLoaderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGYRBlooms(on: root)
        addGYRStems(on: root)
        addGYRLeaves(on: root)
        addGYRBees(on: root)
        addGYRDew(on: root)
        addGYRGrass(on: root)
        addGYRButterfly(on: root)
        addGYRStone(on: root)
        addGYRSoil(on: root)
        addGYRCloth(on: root)
        addGYRBase(on: root)
        addGYRShadow(on: root)
        polishSoftManureLoaderMossCrestMaterials(on: root)
    }

    private static func addGYRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGYRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYRBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softManureLoaderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYRStems(on root: SCNNode) {
        if root.childNode(withName: "htGYRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYRStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softManureLoaderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGYRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYRLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softManureLoaderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGYRBees(on root: SCNNode) {
        if root.childNode(withName: "htGYRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYRBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softManureLoaderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYRDew(on root: SCNNode) {
        if root.childNode(withName: "htGYRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYRDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softManureLoaderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGYRGrass(on root: SCNNode) {
        if root.childNode(withName: "htGYRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYRGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softManureLoaderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGYRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGYRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYRButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softManureLoaderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYRStone(on root: SCNNode) {
        if root.childNode(withName: "htGYRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYRStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softManureLoaderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYRSoil(on root: SCNNode) {
        if root.childNode(withName: "htGYRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYRSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softManureLoaderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYRCloth(on root: SCNNode) {
        if root.childNode(withName: "htGYRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYRCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softManureLoaderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYRBase(on root: SCNNode) {
        if root.childNode(withName: "htGYRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYRBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softManureLoaderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYRShadow(on root: SCNNode) {
        if root.childNode(withName: "htGYRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYRShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softManureLoaderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManureLoaderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
