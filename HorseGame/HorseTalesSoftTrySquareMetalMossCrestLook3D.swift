import SceneKit
import UIKit

/// Soft HT SoftTrySquareMetalMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrySquareMetalMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEFHBlooms(on: root)
        addEFHStems(on: root)
        addEFHLeaves(on: root)
        addEFHBees(on: root)
        addEFHDew(on: root)
        addEFHGrass(on: root)
        addEFHButterfly(on: root)
        addEFHStone(on: root)
        addEFHSoil(on: root)
        addEFHCloth(on: root)
        addEFHBase(on: root)
        addEFHShadow(on: root)
        polishSoftTrySquareMetalMossCrestMaterials(on: root)
    }

    private static func addEFHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEFHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrySquareMetalMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFHStems(on root: SCNNode) {
        if root.childNode(withName: "htEFHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrySquareMetalMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEFHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrySquareMetalMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEFHBees(on root: SCNNode) {
        if root.childNode(withName: "htEFHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrySquareMetalMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFHDew(on root: SCNNode) {
        if root.childNode(withName: "htEFHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrySquareMetalMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEFHGrass(on root: SCNNode) {
        if root.childNode(withName: "htEFHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrySquareMetalMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEFHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEFHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrySquareMetalMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFHStone(on root: SCNNode) {
        if root.childNode(withName: "htEFHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrySquareMetalMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFHSoil(on root: SCNNode) {
        if root.childNode(withName: "htEFHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrySquareMetalMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFHCloth(on root: SCNNode) {
        if root.childNode(withName: "htEFHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrySquareMetalMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFHBase(on root: SCNNode) {
        if root.childNode(withName: "htEFHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrySquareMetalMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFHShadow(on root: SCNNode) {
        if root.childNode(withName: "htEFHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrySquareMetalMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrySquareMetalMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
