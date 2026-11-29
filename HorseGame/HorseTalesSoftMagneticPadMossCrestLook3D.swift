import SceneKit
import UIKit

/// Soft HT SoftMagneticPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMagneticPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBBUBlooms(on: root)
        addBBUStems(on: root)
        addBBULeaves(on: root)
        addBBUBees(on: root)
        addBBUDew(on: root)
        addBBUGrass(on: root)
        addBBUButterfly(on: root)
        addBBUStone(on: root)
        addBBUSoil(on: root)
        addBBUCloth(on: root)
        addBBUBase(on: root)
        addBBUShadow(on: root)
        polishSoftMagneticPadMossCrestMaterials(on: root)
    }

    private static func addBBUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBBUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMagneticPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBUStems(on root: SCNNode) {
        if root.childNode(withName: "htBBUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMagneticPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBULeaves(on root: SCNNode) {
        if root.childNode(withName: "htBBULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMagneticPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBBUBees(on root: SCNNode) {
        if root.childNode(withName: "htBBUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMagneticPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBUDew(on root: SCNNode) {
        if root.childNode(withName: "htBBUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMagneticPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBBUGrass(on root: SCNNode) {
        if root.childNode(withName: "htBBUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMagneticPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBBUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBBUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMagneticPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBUStone(on root: SCNNode) {
        if root.childNode(withName: "htBBUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMagneticPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBUSoil(on root: SCNNode) {
        if root.childNode(withName: "htBBUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMagneticPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBUCloth(on root: SCNNode) {
        if root.childNode(withName: "htBBUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMagneticPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBUBase(on root: SCNNode) {
        if root.childNode(withName: "htBBUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMagneticPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBUShadow(on root: SCNNode) {
        if root.childNode(withName: "htBBUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMagneticPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMagneticPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
