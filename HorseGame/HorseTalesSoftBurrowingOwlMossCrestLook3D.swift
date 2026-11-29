import SceneKit
import UIKit

/// Soft HT SoftBurrowingOwlMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBurrowingOwlMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBKPBlooms(on: root)
        addBKPStems(on: root)
        addBKPLeaves(on: root)
        addBKPBees(on: root)
        addBKPDew(on: root)
        addBKPGrass(on: root)
        addBKPButterfly(on: root)
        addBKPStone(on: root)
        addBKPSoil(on: root)
        addBKPCloth(on: root)
        addBKPBase(on: root)
        addBKPShadow(on: root)
        polishSoftBurrowingOwlMossCrestMaterials(on: root)
    }

    private static func addBKPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBKPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKPBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBurrowingOwlMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKPStems(on root: SCNNode) {
        if root.childNode(withName: "htBKPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKPStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBurrowingOwlMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBKPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKPLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBurrowingOwlMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBKPBees(on root: SCNNode) {
        if root.childNode(withName: "htBKPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKPBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBurrowingOwlMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKPDew(on root: SCNNode) {
        if root.childNode(withName: "htBKPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKPDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBurrowingOwlMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBKPGrass(on root: SCNNode) {
        if root.childNode(withName: "htBKPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKPGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBurrowingOwlMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBKPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBKPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKPButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBurrowingOwlMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKPStone(on root: SCNNode) {
        if root.childNode(withName: "htBKPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKPStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBurrowingOwlMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKPSoil(on root: SCNNode) {
        if root.childNode(withName: "htBKPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKPSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBurrowingOwlMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKPCloth(on root: SCNNode) {
        if root.childNode(withName: "htBKPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKPCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBurrowingOwlMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKPBase(on root: SCNNode) {
        if root.childNode(withName: "htBKPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKPBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBurrowingOwlMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKPShadow(on root: SCNNode) {
        if root.childNode(withName: "htBKPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKPShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBurrowingOwlMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBurrowingOwlMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
