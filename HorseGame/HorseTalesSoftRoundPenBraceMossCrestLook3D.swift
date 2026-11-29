import SceneKit
import UIKit

/// Soft HT SoftRoundPenBraceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundPenBraceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHBOBlooms(on: root)
        addHBOStems(on: root)
        addHBOLeaves(on: root)
        addHBOBees(on: root)
        addHBODew(on: root)
        addHBOGrass(on: root)
        addHBOButterfly(on: root)
        addHBOStone(on: root)
        addHBOSoil(on: root)
        addHBOCloth(on: root)
        addHBOBase(on: root)
        addHBOShadow(on: root)
        polishSoftRoundPenBraceMossCrestMaterials(on: root)
    }

    private static func addHBOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHBOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundPenBraceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBOStems(on root: SCNNode) {
        if root.childNode(withName: "htHBOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundPenBraceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHBOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundPenBraceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHBOBees(on root: SCNNode) {
        if root.childNode(withName: "htHBOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundPenBraceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBODew(on root: SCNNode) {
        if root.childNode(withName: "htHBODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundPenBraceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHBOGrass(on root: SCNNode) {
        if root.childNode(withName: "htHBOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundPenBraceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHBOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHBOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundPenBraceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBOStone(on root: SCNNode) {
        if root.childNode(withName: "htHBOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundPenBraceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBOSoil(on root: SCNNode) {
        if root.childNode(withName: "htHBOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRoundPenBraceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBOCloth(on root: SCNNode) {
        if root.childNode(withName: "htHBOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRoundPenBraceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBOBase(on root: SCNNode) {
        if root.childNode(withName: "htHBOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRoundPenBraceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBOShadow(on root: SCNNode) {
        if root.childNode(withName: "htHBOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRoundPenBraceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundPenBraceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
