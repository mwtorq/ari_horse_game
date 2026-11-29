import SceneKit
import UIKit

/// Soft HT SoftMossCarpetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMossCarpetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAQPBlooms(on: root)
        addAQPStems(on: root)
        addAQPLeaves(on: root)
        addAQPBees(on: root)
        addAQPDew(on: root)
        addAQPGrass(on: root)
        addAQPButterfly(on: root)
        addAQPStone(on: root)
        addAQPSoil(on: root)
        addAQPCloth(on: root)
        addAQPBase(on: root)
        addAQPShadow(on: root)
        polishSoftMossCarpetMossCrestMaterials(on: root)
    }

    private static func addAQPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAQPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQPBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softMossCarpetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQPStems(on root: SCNNode) {
        if root.childNode(withName: "htAQPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQPStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softMossCarpetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAQPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQPLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softMossCarpetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAQPBees(on root: SCNNode) {
        if root.childNode(withName: "htAQPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQPBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softMossCarpetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQPDew(on root: SCNNode) {
        if root.childNode(withName: "htAQPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQPDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softMossCarpetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAQPGrass(on root: SCNNode) {
        if root.childNode(withName: "htAQPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQPGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softMossCarpetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAQPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAQPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQPButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softMossCarpetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQPStone(on root: SCNNode) {
        if root.childNode(withName: "htAQPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQPStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softMossCarpetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQPSoil(on root: SCNNode) {
        if root.childNode(withName: "htAQPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQPSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMossCarpetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQPCloth(on root: SCNNode) {
        if root.childNode(withName: "htAQPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQPCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMossCarpetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQPBase(on root: SCNNode) {
        if root.childNode(withName: "htAQPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQPBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMossCarpetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQPShadow(on root: SCNNode) {
        if root.childNode(withName: "htAQPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQPShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMossCarpetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMossCarpetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
