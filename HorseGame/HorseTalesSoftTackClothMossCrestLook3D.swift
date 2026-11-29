import SceneKit
import UIKit

/// Soft HT SoftTackClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEOUBlooms(on: root)
        addEOUStems(on: root)
        addEOULeaves(on: root)
        addEOUBees(on: root)
        addEOUDew(on: root)
        addEOUGrass(on: root)
        addEOUButterfly(on: root)
        addEOUStone(on: root)
        addEOUSoil(on: root)
        addEOUCloth(on: root)
        addEOUBase(on: root)
        addEOUShadow(on: root)
        polishSoftTackClothMossCrestMaterials(on: root)
    }

    private static func addEOUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEOUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOUStems(on root: SCNNode) {
        if root.childNode(withName: "htEOUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOULeaves(on root: SCNNode) {
        if root.childNode(withName: "htEOULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEOUBees(on root: SCNNode) {
        if root.childNode(withName: "htEOUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOUDew(on root: SCNNode) {
        if root.childNode(withName: "htEOUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEOUGrass(on root: SCNNode) {
        if root.childNode(withName: "htEOUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEOUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEOUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOUStone(on root: SCNNode) {
        if root.childNode(withName: "htEOUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOUSoil(on root: SCNNode) {
        if root.childNode(withName: "htEOUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOUCloth(on root: SCNNode) {
        if root.childNode(withName: "htEOUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOUBase(on root: SCNNode) {
        if root.childNode(withName: "htEOUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOUShadow(on root: SCNNode) {
        if root.childNode(withName: "htEOUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
