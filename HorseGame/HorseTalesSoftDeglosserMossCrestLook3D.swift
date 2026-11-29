import SceneKit
import UIKit

/// Soft HT SoftDeglosserMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDeglosserMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDIUBlooms(on: root)
        addDIUStems(on: root)
        addDIULeaves(on: root)
        addDIUBees(on: root)
        addDIUDew(on: root)
        addDIUGrass(on: root)
        addDIUButterfly(on: root)
        addDIUStone(on: root)
        addDIUSoil(on: root)
        addDIUCloth(on: root)
        addDIUBase(on: root)
        addDIUShadow(on: root)
        polishSoftDeglosserMossCrestMaterials(on: root)
    }

    private static func addDIUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDIUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDeglosserMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIUStems(on root: SCNNode) {
        if root.childNode(withName: "htDIUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDeglosserMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIULeaves(on root: SCNNode) {
        if root.childNode(withName: "htDIULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDeglosserMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDIUBees(on root: SCNNode) {
        if root.childNode(withName: "htDIUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDeglosserMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIUDew(on root: SCNNode) {
        if root.childNode(withName: "htDIUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDeglosserMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDIUGrass(on root: SCNNode) {
        if root.childNode(withName: "htDIUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDeglosserMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDIUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDIUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDeglosserMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIUStone(on root: SCNNode) {
        if root.childNode(withName: "htDIUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDeglosserMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIUSoil(on root: SCNNode) {
        if root.childNode(withName: "htDIUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDeglosserMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIUCloth(on root: SCNNode) {
        if root.childNode(withName: "htDIUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDeglosserMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIUBase(on root: SCNNode) {
        if root.childNode(withName: "htDIUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDeglosserMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIUShadow(on root: SCNNode) {
        if root.childNode(withName: "htDIUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDeglosserMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDeglosserMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
