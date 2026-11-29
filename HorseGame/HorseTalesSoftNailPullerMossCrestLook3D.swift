import SceneKit
import UIKit

/// Soft HT SoftNailPullerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNailPullerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDAUBlooms(on: root)
        addDAUStems(on: root)
        addDAULeaves(on: root)
        addDAUBees(on: root)
        addDAUDew(on: root)
        addDAUGrass(on: root)
        addDAUButterfly(on: root)
        addDAUStone(on: root)
        addDAUSoil(on: root)
        addDAUCloth(on: root)
        addDAUBase(on: root)
        addDAUShadow(on: root)
        polishSoftNailPullerMossCrestMaterials(on: root)
    }

    private static func addDAUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDAUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNailPullerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAUStems(on root: SCNNode) {
        if root.childNode(withName: "htDAUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNailPullerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAULeaves(on root: SCNNode) {
        if root.childNode(withName: "htDAULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNailPullerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDAUBees(on root: SCNNode) {
        if root.childNode(withName: "htDAUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNailPullerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAUDew(on root: SCNNode) {
        if root.childNode(withName: "htDAUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNailPullerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDAUGrass(on root: SCNNode) {
        if root.childNode(withName: "htDAUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNailPullerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDAUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDAUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNailPullerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAUStone(on root: SCNNode) {
        if root.childNode(withName: "htDAUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNailPullerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAUSoil(on root: SCNNode) {
        if root.childNode(withName: "htDAUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNailPullerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAUCloth(on root: SCNNode) {
        if root.childNode(withName: "htDAUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNailPullerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAUBase(on root: SCNNode) {
        if root.childNode(withName: "htDAUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNailPullerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAUShadow(on root: SCNNode) {
        if root.childNode(withName: "htDAUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNailPullerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNailPullerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
