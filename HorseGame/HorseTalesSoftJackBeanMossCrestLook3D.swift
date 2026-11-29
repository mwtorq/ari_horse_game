import SceneKit
import UIKit

/// Soft HT SoftJackBeanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJackBeanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addACPBlooms(on: root)
        addACPStems(on: root)
        addACPLeaves(on: root)
        addACPBees(on: root)
        addACPDew(on: root)
        addACPGrass(on: root)
        addACPButterfly(on: root)
        addACPStone(on: root)
        addACPSoil(on: root)
        addACPCloth(on: root)
        addACPBase(on: root)
        addACPShadow(on: root)
        polishSoftJackBeanMossCrestMaterials(on: root)
    }

    private static func addACPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htACPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softJackBeanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACPStems(on root: SCNNode) {
        if root.childNode(withName: "htACPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softJackBeanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htACPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softJackBeanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addACPBees(on root: SCNNode) {
        if root.childNode(withName: "htACPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softJackBeanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACPDew(on root: SCNNode) {
        if root.childNode(withName: "htACPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softJackBeanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addACPGrass(on root: SCNNode) {
        if root.childNode(withName: "htACPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softJackBeanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addACPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htACPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softJackBeanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACPStone(on root: SCNNode) {
        if root.childNode(withName: "htACPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softJackBeanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACPSoil(on root: SCNNode) {
        if root.childNode(withName: "htACPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJackBeanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACPCloth(on root: SCNNode) {
        if root.childNode(withName: "htACPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJackBeanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACPBase(on root: SCNNode) {
        if root.childNode(withName: "htACPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJackBeanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACPShadow(on root: SCNNode) {
        if root.childNode(withName: "htACPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJackBeanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJackBeanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
