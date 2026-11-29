import SceneKit
import UIKit

/// Soft HT SoftBronchoscopeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBronchoscopeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGHABlooms(on: root)
        addGHAStems(on: root)
        addGHALeaves(on: root)
        addGHABees(on: root)
        addGHADew(on: root)
        addGHAGrass(on: root)
        addGHAButterfly(on: root)
        addGHAStone(on: root)
        addGHASoil(on: root)
        addGHACloth(on: root)
        addGHABase(on: root)
        addGHAShadow(on: root)
        polishSoftBronchoscopeBarnMossCrestMaterials(on: root)
    }

    private static func addGHABlooms(on root: SCNNode) {
        if root.childNode(withName: "htGHABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBronchoscopeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHAStems(on root: SCNNode) {
        if root.childNode(withName: "htGHAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBronchoscopeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHALeaves(on root: SCNNode) {
        if root.childNode(withName: "htGHALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBronchoscopeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGHABees(on root: SCNNode) {
        if root.childNode(withName: "htGHABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBronchoscopeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHADew(on root: SCNNode) {
        if root.childNode(withName: "htGHADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBronchoscopeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGHAGrass(on root: SCNNode) {
        if root.childNode(withName: "htGHAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBronchoscopeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGHAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGHAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBronchoscopeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHAStone(on root: SCNNode) {
        if root.childNode(withName: "htGHAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBronchoscopeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHASoil(on root: SCNNode) {
        if root.childNode(withName: "htGHASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBronchoscopeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHACloth(on root: SCNNode) {
        if root.childNode(withName: "htGHACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBronchoscopeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHABase(on root: SCNNode) {
        if root.childNode(withName: "htGHABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBronchoscopeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHAShadow(on root: SCNNode) {
        if root.childNode(withName: "htGHAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBronchoscopeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBronchoscopeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
