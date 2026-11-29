import SceneKit
import UIKit

/// Soft HT SoftCavesonNosebandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCavesonNosebandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFIUBlooms(on: root)
        addFIUStems(on: root)
        addFIULeaves(on: root)
        addFIUBees(on: root)
        addFIUDew(on: root)
        addFIUGrass(on: root)
        addFIUButterfly(on: root)
        addFIUStone(on: root)
        addFIUSoil(on: root)
        addFIUCloth(on: root)
        addFIUBase(on: root)
        addFIUShadow(on: root)
        polishSoftCavesonNosebandMossCrestMaterials(on: root)
    }

    private static func addFIUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFIUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCavesonNosebandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIUStems(on root: SCNNode) {
        if root.childNode(withName: "htFIUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCavesonNosebandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIULeaves(on root: SCNNode) {
        if root.childNode(withName: "htFIULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCavesonNosebandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFIUBees(on root: SCNNode) {
        if root.childNode(withName: "htFIUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCavesonNosebandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIUDew(on root: SCNNode) {
        if root.childNode(withName: "htFIUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCavesonNosebandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFIUGrass(on root: SCNNode) {
        if root.childNode(withName: "htFIUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCavesonNosebandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFIUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFIUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCavesonNosebandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIUStone(on root: SCNNode) {
        if root.childNode(withName: "htFIUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCavesonNosebandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIUSoil(on root: SCNNode) {
        if root.childNode(withName: "htFIUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCavesonNosebandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIUCloth(on root: SCNNode) {
        if root.childNode(withName: "htFIUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCavesonNosebandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIUBase(on root: SCNNode) {
        if root.childNode(withName: "htFIUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCavesonNosebandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIUShadow(on root: SCNNode) {
        if root.childNode(withName: "htFIUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCavesonNosebandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCavesonNosebandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
