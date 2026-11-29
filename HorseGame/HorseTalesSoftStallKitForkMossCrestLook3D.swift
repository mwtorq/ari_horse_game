import SceneKit
import UIKit

/// Soft HT SoftStallKitForkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallKitForkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHIUBlooms(on: root)
        addHIUStems(on: root)
        addHIULeaves(on: root)
        addHIUBees(on: root)
        addHIUDew(on: root)
        addHIUGrass(on: root)
        addHIUButterfly(on: root)
        addHIUStone(on: root)
        addHIUSoil(on: root)
        addHIUCloth(on: root)
        addHIUBase(on: root)
        addHIUShadow(on: root)
        polishSoftStallKitForkMossCrestMaterials(on: root)
    }

    private static func addHIUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHIUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallKitForkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIUStems(on root: SCNNode) {
        if root.childNode(withName: "htHIUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallKitForkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIULeaves(on root: SCNNode) {
        if root.childNode(withName: "htHIULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallKitForkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHIUBees(on root: SCNNode) {
        if root.childNode(withName: "htHIUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallKitForkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIUDew(on root: SCNNode) {
        if root.childNode(withName: "htHIUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallKitForkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHIUGrass(on root: SCNNode) {
        if root.childNode(withName: "htHIUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallKitForkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHIUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHIUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallKitForkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIUStone(on root: SCNNode) {
        if root.childNode(withName: "htHIUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallKitForkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIUSoil(on root: SCNNode) {
        if root.childNode(withName: "htHIUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStallKitForkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIUCloth(on root: SCNNode) {
        if root.childNode(withName: "htHIUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStallKitForkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIUBase(on root: SCNNode) {
        if root.childNode(withName: "htHIUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStallKitForkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIUShadow(on root: SCNNode) {
        if root.childNode(withName: "htHIUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStallKitForkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallKitForkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
