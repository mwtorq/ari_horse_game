import SceneKit
import UIKit

/// Soft HT SoftRomifidineVialMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRomifidineVialMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGHLBlooms(on: root)
        addGHLStems(on: root)
        addGHLLeaves(on: root)
        addGHLBees(on: root)
        addGHLDew(on: root)
        addGHLGrass(on: root)
        addGHLButterfly(on: root)
        addGHLStone(on: root)
        addGHLSoil(on: root)
        addGHLCloth(on: root)
        addGHLBase(on: root)
        addGHLShadow(on: root)
        polishSoftRomifidineVialMossCrestMaterials(on: root)
    }

    private static func addGHLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGHLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRomifidineVialMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHLStems(on root: SCNNode) {
        if root.childNode(withName: "htGHLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRomifidineVialMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGHLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRomifidineVialMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGHLBees(on root: SCNNode) {
        if root.childNode(withName: "htGHLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRomifidineVialMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHLDew(on root: SCNNode) {
        if root.childNode(withName: "htGHLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRomifidineVialMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGHLGrass(on root: SCNNode) {
        if root.childNode(withName: "htGHLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRomifidineVialMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGHLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGHLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRomifidineVialMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHLStone(on root: SCNNode) {
        if root.childNode(withName: "htGHLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRomifidineVialMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHLSoil(on root: SCNNode) {
        if root.childNode(withName: "htGHLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRomifidineVialMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHLCloth(on root: SCNNode) {
        if root.childNode(withName: "htGHLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRomifidineVialMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHLBase(on root: SCNNode) {
        if root.childNode(withName: "htGHLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRomifidineVialMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHLShadow(on root: SCNNode) {
        if root.childNode(withName: "htGHLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRomifidineVialMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRomifidineVialMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
