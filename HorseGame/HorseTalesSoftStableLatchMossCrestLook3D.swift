import SceneKit
import UIKit

/// Soft HT SoftStableLatchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableLatchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGQXBlooms(on: root)
        addGQXStems(on: root)
        addGQXLeaves(on: root)
        addGQXBees(on: root)
        addGQXDew(on: root)
        addGQXGrass(on: root)
        addGQXButterfly(on: root)
        addGQXStone(on: root)
        addGQXSoil(on: root)
        addGQXCloth(on: root)
        addGQXBase(on: root)
        addGQXShadow(on: root)
        polishSoftStableLatchMossCrestMaterials(on: root)
    }

    private static func addGQXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGQXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableLatchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQXStems(on root: SCNNode) {
        if root.childNode(withName: "htGQXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableLatchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGQXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableLatchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGQXBees(on root: SCNNode) {
        if root.childNode(withName: "htGQXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableLatchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQXDew(on root: SCNNode) {
        if root.childNode(withName: "htGQXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableLatchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGQXGrass(on root: SCNNode) {
        if root.childNode(withName: "htGQXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableLatchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGQXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGQXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableLatchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQXStone(on root: SCNNode) {
        if root.childNode(withName: "htGQXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableLatchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQXSoil(on root: SCNNode) {
        if root.childNode(withName: "htGQXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStableLatchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQXCloth(on root: SCNNode) {
        if root.childNode(withName: "htGQXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStableLatchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQXBase(on root: SCNNode) {
        if root.childNode(withName: "htGQXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStableLatchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQXShadow(on root: SCNNode) {
        if root.childNode(withName: "htGQXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStableLatchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableLatchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
