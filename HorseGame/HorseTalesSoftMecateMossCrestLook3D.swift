import SceneKit
import UIKit

/// Soft HT SoftMecateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMecateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAWOBlooms(on: root)
        addAWOStems(on: root)
        addAWOLeaves(on: root)
        addAWOBees(on: root)
        addAWODew(on: root)
        addAWOGrass(on: root)
        addAWOButterfly(on: root)
        addAWOStone(on: root)
        addAWOSoil(on: root)
        addAWOCloth(on: root)
        addAWOBase(on: root)
        addAWOShadow(on: root)
        polishSoftMecateMossCrestMaterials(on: root)
    }

    private static func addAWOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAWOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMecateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWOStems(on root: SCNNode) {
        if root.childNode(withName: "htAWOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMecateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAWOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMecateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAWOBees(on root: SCNNode) {
        if root.childNode(withName: "htAWOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMecateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWODew(on root: SCNNode) {
        if root.childNode(withName: "htAWODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMecateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAWOGrass(on root: SCNNode) {
        if root.childNode(withName: "htAWOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMecateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAWOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAWOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMecateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWOStone(on root: SCNNode) {
        if root.childNode(withName: "htAWOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMecateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWOSoil(on root: SCNNode) {
        if root.childNode(withName: "htAWOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMecateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWOCloth(on root: SCNNode) {
        if root.childNode(withName: "htAWOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMecateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWOBase(on root: SCNNode) {
        if root.childNode(withName: "htAWOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMecateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWOShadow(on root: SCNNode) {
        if root.childNode(withName: "htAWOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMecateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMecateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
