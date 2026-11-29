import SceneKit
import UIKit

/// Soft HT SoftShoulderGuardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShoulderGuardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBTXBlooms(on: root)
        addBTXStems(on: root)
        addBTXLeaves(on: root)
        addBTXBees(on: root)
        addBTXDew(on: root)
        addBTXGrass(on: root)
        addBTXButterfly(on: root)
        addBTXStone(on: root)
        addBTXSoil(on: root)
        addBTXCloth(on: root)
        addBTXBase(on: root)
        addBTXShadow(on: root)
        polishSoftShoulderGuardMossCrestMaterials(on: root)
    }

    private static func addBTXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBTXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTXBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softShoulderGuardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTXStems(on root: SCNNode) {
        if root.childNode(withName: "htBTXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTXStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softShoulderGuardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBTXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTXLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softShoulderGuardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBTXBees(on root: SCNNode) {
        if root.childNode(withName: "htBTXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTXBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softShoulderGuardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTXDew(on root: SCNNode) {
        if root.childNode(withName: "htBTXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTXDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softShoulderGuardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBTXGrass(on root: SCNNode) {
        if root.childNode(withName: "htBTXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTXGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softShoulderGuardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBTXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBTXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTXButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softShoulderGuardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTXStone(on root: SCNNode) {
        if root.childNode(withName: "htBTXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTXStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softShoulderGuardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTXSoil(on root: SCNNode) {
        if root.childNode(withName: "htBTXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTXSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShoulderGuardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTXCloth(on root: SCNNode) {
        if root.childNode(withName: "htBTXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTXCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShoulderGuardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTXBase(on root: SCNNode) {
        if root.childNode(withName: "htBTXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTXBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShoulderGuardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTXShadow(on root: SCNNode) {
        if root.childNode(withName: "htBTXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTXShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShoulderGuardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShoulderGuardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
