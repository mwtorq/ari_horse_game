import SceneKit
import UIKit

/// Soft HT SoftStableBroomMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableBroomMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addATUBlooms(on: root)
        addATUStems(on: root)
        addATULeaves(on: root)
        addATUBees(on: root)
        addATUDew(on: root)
        addATUGrass(on: root)
        addATUButterfly(on: root)
        addATUStone(on: root)
        addATUSoil(on: root)
        addATUCloth(on: root)
        addATUBase(on: root)
        addATUShadow(on: root)
        polishSoftStableBroomMossCrestMaterials(on: root)
    }

    private static func addATUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htATUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableBroomMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATUStems(on root: SCNNode) {
        if root.childNode(withName: "htATUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableBroomMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATULeaves(on root: SCNNode) {
        if root.childNode(withName: "htATULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableBroomMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addATUBees(on root: SCNNode) {
        if root.childNode(withName: "htATUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableBroomMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATUDew(on root: SCNNode) {
        if root.childNode(withName: "htATUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableBroomMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addATUGrass(on root: SCNNode) {
        if root.childNode(withName: "htATUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableBroomMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addATUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htATUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableBroomMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATUStone(on root: SCNNode) {
        if root.childNode(withName: "htATUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableBroomMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATUSoil(on root: SCNNode) {
        if root.childNode(withName: "htATUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStableBroomMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATUCloth(on root: SCNNode) {
        if root.childNode(withName: "htATUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStableBroomMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATUBase(on root: SCNNode) {
        if root.childNode(withName: "htATUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStableBroomMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATUShadow(on root: SCNNode) {
        if root.childNode(withName: "htATUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStableBroomMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableBroomMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
