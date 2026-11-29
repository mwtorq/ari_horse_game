import SceneKit
import UIKit

/// Soft HT SoftFourInHandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFourInHandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBXHBlooms(on: root)
        addBXHStems(on: root)
        addBXHLeaves(on: root)
        addBXHBees(on: root)
        addBXHDew(on: root)
        addBXHGrass(on: root)
        addBXHButterfly(on: root)
        addBXHStone(on: root)
        addBXHSoil(on: root)
        addBXHCloth(on: root)
        addBXHBase(on: root)
        addBXHShadow(on: root)
        polishSoftFourInHandMossCrestMaterials(on: root)
    }

    private static func addBXHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBXHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXHBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFourInHandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXHStems(on root: SCNNode) {
        if root.childNode(withName: "htBXHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXHStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFourInHandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBXHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXHLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFourInHandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBXHBees(on root: SCNNode) {
        if root.childNode(withName: "htBXHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXHBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFourInHandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXHDew(on root: SCNNode) {
        if root.childNode(withName: "htBXHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXHDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFourInHandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBXHGrass(on root: SCNNode) {
        if root.childNode(withName: "htBXHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXHGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFourInHandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBXHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBXHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXHButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFourInHandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXHStone(on root: SCNNode) {
        if root.childNode(withName: "htBXHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXHStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFourInHandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXHSoil(on root: SCNNode) {
        if root.childNode(withName: "htBXHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXHSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFourInHandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXHCloth(on root: SCNNode) {
        if root.childNode(withName: "htBXHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXHCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFourInHandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXHBase(on root: SCNNode) {
        if root.childNode(withName: "htBXHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXHBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFourInHandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXHShadow(on root: SCNNode) {
        if root.childNode(withName: "htBXHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXHShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFourInHandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFourInHandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
