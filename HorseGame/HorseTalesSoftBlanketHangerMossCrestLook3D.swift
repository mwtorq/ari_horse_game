import SceneKit
import UIKit

/// Soft HT SoftBlanketHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHRHBlooms(on: root)
        addHRHStems(on: root)
        addHRHLeaves(on: root)
        addHRHBees(on: root)
        addHRHDew(on: root)
        addHRHGrass(on: root)
        addHRHButterfly(on: root)
        addHRHStone(on: root)
        addHRHSoil(on: root)
        addHRHCloth(on: root)
        addHRHBase(on: root)
        addHRHShadow(on: root)
        polishSoftBlanketHangerMossCrestMaterials(on: root)
    }

    private static func addHRHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHRHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRHStems(on root: SCNNode) {
        if root.childNode(withName: "htHRHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHRHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHRHBees(on root: SCNNode) {
        if root.childNode(withName: "htHRHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRHDew(on root: SCNNode) {
        if root.childNode(withName: "htHRHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHRHGrass(on root: SCNNode) {
        if root.childNode(withName: "htHRHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHRHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHRHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRHStone(on root: SCNNode) {
        if root.childNode(withName: "htHRHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRHSoil(on root: SCNNode) {
        if root.childNode(withName: "htHRHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBlanketHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRHCloth(on root: SCNNode) {
        if root.childNode(withName: "htHRHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBlanketHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRHBase(on root: SCNNode) {
        if root.childNode(withName: "htHRHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBlanketHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRHShadow(on root: SCNNode) {
        if root.childNode(withName: "htHRHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBlanketHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
