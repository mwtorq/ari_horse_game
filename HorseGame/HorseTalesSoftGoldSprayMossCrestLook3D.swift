import SceneKit
import UIKit

/// Soft HT SoftGoldSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGoldSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBCSBlooms(on: root)
        addBCSStems(on: root)
        addBCSLeaves(on: root)
        addBCSBees(on: root)
        addBCSDew(on: root)
        addBCSGrass(on: root)
        addBCSButterfly(on: root)
        addBCSStone(on: root)
        addBCSSoil(on: root)
        addBCSCloth(on: root)
        addBCSBase(on: root)
        addBCSShadow(on: root)
        polishSoftGoldSprayMossCrestMaterials(on: root)
    }

    private static func addBCSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBCSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGoldSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCSStems(on root: SCNNode) {
        if root.childNode(withName: "htBCSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGoldSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBCSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGoldSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBCSBees(on root: SCNNode) {
        if root.childNode(withName: "htBCSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGoldSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCSDew(on root: SCNNode) {
        if root.childNode(withName: "htBCSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGoldSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBCSGrass(on root: SCNNode) {
        if root.childNode(withName: "htBCSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGoldSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBCSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBCSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGoldSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCSStone(on root: SCNNode) {
        if root.childNode(withName: "htBCSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGoldSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCSSoil(on root: SCNNode) {
        if root.childNode(withName: "htBCSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGoldSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCSCloth(on root: SCNNode) {
        if root.childNode(withName: "htBCSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGoldSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCSBase(on root: SCNNode) {
        if root.childNode(withName: "htBCSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGoldSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCSShadow(on root: SCNNode) {
        if root.childNode(withName: "htBCSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGoldSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGoldSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
