import SceneKit
import UIKit

/// Soft HT SoftEquiFitBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEquiFitBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCHUBlooms(on: root)
        addCHUStems(on: root)
        addCHULeaves(on: root)
        addCHUBees(on: root)
        addCHUDew(on: root)
        addCHUGrass(on: root)
        addCHUButterfly(on: root)
        addCHUStone(on: root)
        addCHUSoil(on: root)
        addCHUCloth(on: root)
        addCHUBase(on: root)
        addCHUShadow(on: root)
        polishSoftEquiFitBootMossCrestMaterials(on: root)
    }

    private static func addCHUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCHUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softEquiFitBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHUStems(on root: SCNNode) {
        if root.childNode(withName: "htCHUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softEquiFitBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHULeaves(on root: SCNNode) {
        if root.childNode(withName: "htCHULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softEquiFitBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCHUBees(on root: SCNNode) {
        if root.childNode(withName: "htCHUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softEquiFitBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHUDew(on root: SCNNode) {
        if root.childNode(withName: "htCHUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softEquiFitBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCHUGrass(on root: SCNNode) {
        if root.childNode(withName: "htCHUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softEquiFitBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCHUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCHUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softEquiFitBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHUStone(on root: SCNNode) {
        if root.childNode(withName: "htCHUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softEquiFitBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHUSoil(on root: SCNNode) {
        if root.childNode(withName: "htCHUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEquiFitBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHUCloth(on root: SCNNode) {
        if root.childNode(withName: "htCHUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEquiFitBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHUBase(on root: SCNNode) {
        if root.childNode(withName: "htCHUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEquiFitBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHUShadow(on root: SCNNode) {
        if root.childNode(withName: "htCHUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEquiFitBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEquiFitBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
