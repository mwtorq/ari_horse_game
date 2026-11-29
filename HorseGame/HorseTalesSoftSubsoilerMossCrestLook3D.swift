import SceneKit
import UIKit

/// Soft HT SoftSubsoilerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSubsoilerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCAIBlooms(on: root)
        addCAIStems(on: root)
        addCAILeaves(on: root)
        addCAIBees(on: root)
        addCAIDew(on: root)
        addCAIGrass(on: root)
        addCAIButterfly(on: root)
        addCAIStone(on: root)
        addCAISoil(on: root)
        addCAICloth(on: root)
        addCAIBase(on: root)
        addCAIShadow(on: root)
        polishSoftSubsoilerMossCrestMaterials(on: root)
    }

    private static func addCAIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCAIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSubsoilerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAIStems(on root: SCNNode) {
        if root.childNode(withName: "htCAIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSubsoilerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCAILeaves(on root: SCNNode) {
        if root.childNode(withName: "htCAILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSubsoilerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCAIBees(on root: SCNNode) {
        if root.childNode(withName: "htCAIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSubsoilerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAIDew(on root: SCNNode) {
        if root.childNode(withName: "htCAIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSubsoilerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCAIGrass(on root: SCNNode) {
        if root.childNode(withName: "htCAIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSubsoilerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCAIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCAIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSubsoilerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAIStone(on root: SCNNode) {
        if root.childNode(withName: "htCAIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSubsoilerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCAISoil(on root: SCNNode) {
        if root.childNode(withName: "htCAISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSubsoilerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAICloth(on root: SCNNode) {
        if root.childNode(withName: "htCAICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSubsoilerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAIBase(on root: SCNNode) {
        if root.childNode(withName: "htCAIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSubsoilerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAIShadow(on root: SCNNode) {
        if root.childNode(withName: "htCAIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSubsoilerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSubsoilerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
