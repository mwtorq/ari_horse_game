import SceneKit
import UIKit

/// Soft HT SoftHomingPigeonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHomingPigeonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBOPBlooms(on: root)
        addBOPStems(on: root)
        addBOPLeaves(on: root)
        addBOPBees(on: root)
        addBOPDew(on: root)
        addBOPGrass(on: root)
        addBOPButterfly(on: root)
        addBOPStone(on: root)
        addBOPSoil(on: root)
        addBOPCloth(on: root)
        addBOPBase(on: root)
        addBOPShadow(on: root)
        polishSoftHomingPigeonMossCrestMaterials(on: root)
    }

    private static func addBOPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBOPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHomingPigeonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOPStems(on root: SCNNode) {
        if root.childNode(withName: "htBOPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHomingPigeonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBOPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHomingPigeonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBOPBees(on root: SCNNode) {
        if root.childNode(withName: "htBOPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHomingPigeonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOPDew(on root: SCNNode) {
        if root.childNode(withName: "htBOPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHomingPigeonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBOPGrass(on root: SCNNode) {
        if root.childNode(withName: "htBOPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHomingPigeonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBOPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBOPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHomingPigeonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOPStone(on root: SCNNode) {
        if root.childNode(withName: "htBOPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHomingPigeonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOPSoil(on root: SCNNode) {
        if root.childNode(withName: "htBOPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHomingPigeonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOPCloth(on root: SCNNode) {
        if root.childNode(withName: "htBOPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHomingPigeonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOPBase(on root: SCNNode) {
        if root.childNode(withName: "htBOPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHomingPigeonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOPShadow(on root: SCNNode) {
        if root.childNode(withName: "htBOPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHomingPigeonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHomingPigeonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
