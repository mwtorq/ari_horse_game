import SceneKit
import UIKit

/// Soft HT SoftShowBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShowBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBEOBlooms(on: root)
        addBEOStems(on: root)
        addBEOLeaves(on: root)
        addBEOBees(on: root)
        addBEODew(on: root)
        addBEOGrass(on: root)
        addBEOButterfly(on: root)
        addBEOStone(on: root)
        addBEOSoil(on: root)
        addBEOCloth(on: root)
        addBEOBase(on: root)
        addBEOShadow(on: root)
        polishSoftShowBootMossCrestMaterials(on: root)
    }

    private static func addBEOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBEOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softShowBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEOStems(on root: SCNNode) {
        if root.childNode(withName: "htBEOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softShowBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBEOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softShowBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBEOBees(on root: SCNNode) {
        if root.childNode(withName: "htBEOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softShowBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEODew(on root: SCNNode) {
        if root.childNode(withName: "htBEODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softShowBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBEOGrass(on root: SCNNode) {
        if root.childNode(withName: "htBEOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softShowBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBEOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBEOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softShowBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEOStone(on root: SCNNode) {
        if root.childNode(withName: "htBEOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softShowBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEOSoil(on root: SCNNode) {
        if root.childNode(withName: "htBEOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShowBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEOCloth(on root: SCNNode) {
        if root.childNode(withName: "htBEOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShowBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEOBase(on root: SCNNode) {
        if root.childNode(withName: "htBEOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShowBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEOShadow(on root: SCNNode) {
        if root.childNode(withName: "htBEOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShowBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShowBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
