import SceneKit
import UIKit

/// Soft HT SoftShoePullerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShoePullerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCCUBlooms(on: root)
        addCCUStems(on: root)
        addCCULeaves(on: root)
        addCCUBees(on: root)
        addCCUDew(on: root)
        addCCUGrass(on: root)
        addCCUButterfly(on: root)
        addCCUStone(on: root)
        addCCUSoil(on: root)
        addCCUCloth(on: root)
        addCCUBase(on: root)
        addCCUShadow(on: root)
        polishSoftShoePullerMossCrestMaterials(on: root)
    }

    private static func addCCUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCCUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShoePullerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCUStems(on root: SCNNode) {
        if root.childNode(withName: "htCCUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShoePullerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCULeaves(on root: SCNNode) {
        if root.childNode(withName: "htCCULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShoePullerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCCUBees(on root: SCNNode) {
        if root.childNode(withName: "htCCUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShoePullerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCUDew(on root: SCNNode) {
        if root.childNode(withName: "htCCUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShoePullerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCCUGrass(on root: SCNNode) {
        if root.childNode(withName: "htCCUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShoePullerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCCUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCCUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShoePullerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCUStone(on root: SCNNode) {
        if root.childNode(withName: "htCCUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShoePullerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCUSoil(on root: SCNNode) {
        if root.childNode(withName: "htCCUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShoePullerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCUCloth(on root: SCNNode) {
        if root.childNode(withName: "htCCUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShoePullerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCUBase(on root: SCNNode) {
        if root.childNode(withName: "htCCUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShoePullerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCUShadow(on root: SCNNode) {
        if root.childNode(withName: "htCCUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShoePullerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShoePullerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
