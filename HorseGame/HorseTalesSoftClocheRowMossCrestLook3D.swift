import SceneKit
import UIKit

/// Soft HT SoftClocheRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClocheRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAPPBlooms(on: root)
        addAPPStems(on: root)
        addAPPLeaves(on: root)
        addAPPBees(on: root)
        addAPPDew(on: root)
        addAPPGrass(on: root)
        addAPPButterfly(on: root)
        addAPPStone(on: root)
        addAPPSoil(on: root)
        addAPPCloth(on: root)
        addAPPBase(on: root)
        addAPPShadow(on: root)
        polishSoftClocheRowMossCrestMaterials(on: root)
    }

    private static func addAPPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAPPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPPBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softClocheRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPPStems(on root: SCNNode) {
        if root.childNode(withName: "htAPPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPPStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softClocheRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAPPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPPLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softClocheRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAPPBees(on root: SCNNode) {
        if root.childNode(withName: "htAPPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPPBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softClocheRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPPDew(on root: SCNNode) {
        if root.childNode(withName: "htAPPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPPDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softClocheRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAPPGrass(on root: SCNNode) {
        if root.childNode(withName: "htAPPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPPGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softClocheRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAPPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAPPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPPButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softClocheRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPPStone(on root: SCNNode) {
        if root.childNode(withName: "htAPPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPPStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softClocheRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPPSoil(on root: SCNNode) {
        if root.childNode(withName: "htAPPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPPSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softClocheRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPPCloth(on root: SCNNode) {
        if root.childNode(withName: "htAPPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPPCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softClocheRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPPBase(on root: SCNNode) {
        if root.childNode(withName: "htAPPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPPBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softClocheRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPPShadow(on root: SCNNode) {
        if root.childNode(withName: "htAPPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPPShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softClocheRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClocheRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
