import SceneKit
import UIKit

/// Soft HT SoftStrapFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrapFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKNUBlooms(on: root)
        addKNUStems(on: root)
        addKNULeaves(on: root)
        addKNUBees(on: root)
        addKNUDew(on: root)
        addKNUGrass(on: root)
        addKNUButterfly(on: root)
        addKNUStone(on: root)
        addKNUSoil(on: root)
        addKNUCloth(on: root)
        addKNUBase(on: root)
        addKNUShadow(on: root)
        polishSoftStrapFitBarnMossCrestMaterials(on: root)
    }

    private static func addKNUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKNUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrapFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNUStems(on root: SCNNode) {
        if root.childNode(withName: "htKNUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrapFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNULeaves(on root: SCNNode) {
        if root.childNode(withName: "htKNULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrapFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKNUBees(on root: SCNNode) {
        if root.childNode(withName: "htKNUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrapFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNUDew(on root: SCNNode) {
        if root.childNode(withName: "htKNUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrapFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKNUGrass(on root: SCNNode) {
        if root.childNode(withName: "htKNUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrapFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKNUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKNUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrapFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNUStone(on root: SCNNode) {
        if root.childNode(withName: "htKNUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrapFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNUSoil(on root: SCNNode) {
        if root.childNode(withName: "htKNUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStrapFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNUCloth(on root: SCNNode) {
        if root.childNode(withName: "htKNUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStrapFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNUBase(on root: SCNNode) {
        if root.childNode(withName: "htKNUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStrapFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNUShadow(on root: SCNNode) {
        if root.childNode(withName: "htKNUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStrapFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrapFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
