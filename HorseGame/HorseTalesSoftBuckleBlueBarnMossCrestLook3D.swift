import SceneKit
import UIKit

/// Soft HT SoftBuckleBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuckleBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKOPBlooms(on: root)
        addKOPStems(on: root)
        addKOPLeaves(on: root)
        addKOPBees(on: root)
        addKOPDew(on: root)
        addKOPGrass(on: root)
        addKOPButterfly(on: root)
        addKOPStone(on: root)
        addKOPSoil(on: root)
        addKOPCloth(on: root)
        addKOPBase(on: root)
        addKOPShadow(on: root)
        polishSoftBuckleBlueBarnMossCrestMaterials(on: root)
    }

    private static func addKOPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKOPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuckleBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOPStems(on root: SCNNode) {
        if root.childNode(withName: "htKOPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuckleBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKOPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuckleBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKOPBees(on root: SCNNode) {
        if root.childNode(withName: "htKOPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuckleBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOPDew(on root: SCNNode) {
        if root.childNode(withName: "htKOPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuckleBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKOPGrass(on root: SCNNode) {
        if root.childNode(withName: "htKOPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuckleBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKOPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKOPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuckleBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOPStone(on root: SCNNode) {
        if root.childNode(withName: "htKOPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuckleBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOPSoil(on root: SCNNode) {
        if root.childNode(withName: "htKOPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBuckleBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOPCloth(on root: SCNNode) {
        if root.childNode(withName: "htKOPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBuckleBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOPBase(on root: SCNNode) {
        if root.childNode(withName: "htKOPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBuckleBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOPShadow(on root: SCNNode) {
        if root.childNode(withName: "htKOPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBuckleBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuckleBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
