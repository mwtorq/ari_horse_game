import SceneKit
import UIKit

/// Soft HT SoftPassierPolishMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPassierPolishMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFFHBlooms(on: root)
        addFFHStems(on: root)
        addFFHLeaves(on: root)
        addFFHBees(on: root)
        addFFHDew(on: root)
        addFFHGrass(on: root)
        addFFHButterfly(on: root)
        addFFHStone(on: root)
        addFFHSoil(on: root)
        addFFHCloth(on: root)
        addFFHBase(on: root)
        addFFHShadow(on: root)
        polishSoftPassierPolishMossCrestMaterials(on: root)
    }

    private static func addFFHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFFHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPassierPolishMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFHStems(on root: SCNNode) {
        if root.childNode(withName: "htFFHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPassierPolishMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFFHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPassierPolishMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFFHBees(on root: SCNNode) {
        if root.childNode(withName: "htFFHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPassierPolishMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFHDew(on root: SCNNode) {
        if root.childNode(withName: "htFFHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPassierPolishMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFFHGrass(on root: SCNNode) {
        if root.childNode(withName: "htFFHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPassierPolishMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFFHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFFHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPassierPolishMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFHStone(on root: SCNNode) {
        if root.childNode(withName: "htFFHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPassierPolishMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFHSoil(on root: SCNNode) {
        if root.childNode(withName: "htFFHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPassierPolishMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFHCloth(on root: SCNNode) {
        if root.childNode(withName: "htFFHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPassierPolishMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFHBase(on root: SCNNode) {
        if root.childNode(withName: "htFFHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPassierPolishMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFHShadow(on root: SCNNode) {
        if root.childNode(withName: "htFFHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPassierPolishMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPassierPolishMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
