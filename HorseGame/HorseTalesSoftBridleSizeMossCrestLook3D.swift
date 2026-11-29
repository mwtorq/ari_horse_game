import SceneKit
import UIKit

/// Soft HT SoftBridleSizeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleSizeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHOPBlooms(on: root)
        addHOPStems(on: root)
        addHOPLeaves(on: root)
        addHOPBees(on: root)
        addHOPDew(on: root)
        addHOPGrass(on: root)
        addHOPButterfly(on: root)
        addHOPStone(on: root)
        addHOPSoil(on: root)
        addHOPCloth(on: root)
        addHOPBase(on: root)
        addHOPShadow(on: root)
        polishSoftBridleSizeMossCrestMaterials(on: root)
    }

    private static func addHOPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHOPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleSizeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOPStems(on root: SCNNode) {
        if root.childNode(withName: "htHOPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleSizeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHOPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleSizeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHOPBees(on root: SCNNode) {
        if root.childNode(withName: "htHOPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleSizeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOPDew(on root: SCNNode) {
        if root.childNode(withName: "htHOPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleSizeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHOPGrass(on root: SCNNode) {
        if root.childNode(withName: "htHOPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleSizeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHOPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHOPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleSizeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOPStone(on root: SCNNode) {
        if root.childNode(withName: "htHOPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleSizeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOPSoil(on root: SCNNode) {
        if root.childNode(withName: "htHOPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBridleSizeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOPCloth(on root: SCNNode) {
        if root.childNode(withName: "htHOPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBridleSizeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOPBase(on root: SCNNode) {
        if root.childNode(withName: "htHOPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBridleSizeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOPShadow(on root: SCNNode) {
        if root.childNode(withName: "htHOPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBridleSizeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleSizeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
