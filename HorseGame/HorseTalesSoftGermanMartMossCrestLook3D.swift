import SceneKit
import UIKit

/// Soft HT SoftGermanMartMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGermanMartMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBVHBlooms(on: root)
        addBVHStems(on: root)
        addBVHLeaves(on: root)
        addBVHBees(on: root)
        addBVHDew(on: root)
        addBVHGrass(on: root)
        addBVHButterfly(on: root)
        addBVHStone(on: root)
        addBVHSoil(on: root)
        addBVHCloth(on: root)
        addBVHBase(on: root)
        addBVHShadow(on: root)
        polishSoftGermanMartMossCrestMaterials(on: root)
    }

    private static func addBVHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBVHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVHBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGermanMartMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVHStems(on root: SCNNode) {
        if root.childNode(withName: "htBVHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVHStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGermanMartMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBVHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVHLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGermanMartMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBVHBees(on root: SCNNode) {
        if root.childNode(withName: "htBVHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVHBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGermanMartMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVHDew(on root: SCNNode) {
        if root.childNode(withName: "htBVHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVHDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGermanMartMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBVHGrass(on root: SCNNode) {
        if root.childNode(withName: "htBVHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVHGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGermanMartMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBVHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBVHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVHButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGermanMartMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVHStone(on root: SCNNode) {
        if root.childNode(withName: "htBVHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVHStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGermanMartMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVHSoil(on root: SCNNode) {
        if root.childNode(withName: "htBVHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVHSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGermanMartMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVHCloth(on root: SCNNode) {
        if root.childNode(withName: "htBVHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVHCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGermanMartMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVHBase(on root: SCNNode) {
        if root.childNode(withName: "htBVHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVHBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGermanMartMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVHShadow(on root: SCNNode) {
        if root.childNode(withName: "htBVHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVHShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGermanMartMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGermanMartMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
