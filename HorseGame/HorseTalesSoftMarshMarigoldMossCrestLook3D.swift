import SceneKit
import UIKit

/// Soft HT SoftMarshMarigoldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMarshMarigoldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPakBlooms(on: root)
        addPakStems(on: root)
        addPakLeaves(on: root)
        addPakBees(on: root)
        addPakDew(on: root)
        addPakGrass(on: root)
        addPakButterfly(on: root)
        addPakStone(on: root)
        addPakSoil(on: root)
        addPakCloth(on: root)
        addPakBase(on: root)
        addPakShadow(on: root)
        polishSoftMarshMarigoldMossCrestMaterials(on: root)
    }

    private static func addPakBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPakBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPakBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMarshMarigoldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPakStems(on root: SCNNode) {
        if root.childNode(withName: "htPakStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPakStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMarshMarigoldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPakLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPakLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPakLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMarshMarigoldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPakBees(on root: SCNNode) {
        if root.childNode(withName: "htPakBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPakBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMarshMarigoldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPakDew(on root: SCNNode) {
        if root.childNode(withName: "htPakDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPakDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMarshMarigoldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPakGrass(on root: SCNNode) {
        if root.childNode(withName: "htPakGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPakGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMarshMarigoldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPakButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPakButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPakButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMarshMarigoldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPakStone(on root: SCNNode) {
        if root.childNode(withName: "htPakStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPakStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMarshMarigoldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPakSoil(on root: SCNNode) {
        if root.childNode(withName: "htPakSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPakSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMarshMarigoldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPakCloth(on root: SCNNode) {
        if root.childNode(withName: "htPakCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPakCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMarshMarigoldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPakBase(on root: SCNNode) {
        if root.childNode(withName: "htPakBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPakBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMarshMarigoldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPakShadow(on root: SCNNode) {
        if root.childNode(withName: "htPakShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPakShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMarshMarigoldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMarshMarigoldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
