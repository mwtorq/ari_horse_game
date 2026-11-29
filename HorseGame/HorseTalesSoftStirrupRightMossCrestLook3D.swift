import SceneKit
import UIKit

/// Soft HT SoftStirrupRightMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupRightMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHXHBlooms(on: root)
        addHXHStems(on: root)
        addHXHLeaves(on: root)
        addHXHBees(on: root)
        addHXHDew(on: root)
        addHXHGrass(on: root)
        addHXHButterfly(on: root)
        addHXHStone(on: root)
        addHXHSoil(on: root)
        addHXHCloth(on: root)
        addHXHBase(on: root)
        addHXHShadow(on: root)
        polishSoftStirrupRightMossCrestMaterials(on: root)
    }

    private static func addHXHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHXHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupRightMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXHStems(on root: SCNNode) {
        if root.childNode(withName: "htHXHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupRightMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHXHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupRightMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHXHBees(on root: SCNNode) {
        if root.childNode(withName: "htHXHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupRightMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXHDew(on root: SCNNode) {
        if root.childNode(withName: "htHXHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupRightMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHXHGrass(on root: SCNNode) {
        if root.childNode(withName: "htHXHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupRightMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHXHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHXHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupRightMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXHStone(on root: SCNNode) {
        if root.childNode(withName: "htHXHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupRightMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXHSoil(on root: SCNNode) {
        if root.childNode(withName: "htHXHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStirrupRightMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXHCloth(on root: SCNNode) {
        if root.childNode(withName: "htHXHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStirrupRightMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXHBase(on root: SCNNode) {
        if root.childNode(withName: "htHXHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStirrupRightMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXHShadow(on root: SCNNode) {
        if root.childNode(withName: "htHXHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStirrupRightMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupRightMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
