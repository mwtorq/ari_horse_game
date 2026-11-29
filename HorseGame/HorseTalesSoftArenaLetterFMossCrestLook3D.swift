import SceneKit
import UIKit

/// Soft HT SoftArenaLetterFMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArenaLetterFMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFMUBlooms(on: root)
        addFMUStems(on: root)
        addFMULeaves(on: root)
        addFMUBees(on: root)
        addFMUDew(on: root)
        addFMUGrass(on: root)
        addFMUButterfly(on: root)
        addFMUStone(on: root)
        addFMUSoil(on: root)
        addFMUCloth(on: root)
        addFMUBase(on: root)
        addFMUShadow(on: root)
        polishSoftArenaLetterFMossCrestMaterials(on: root)
    }

    private static func addFMUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFMUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softArenaLetterFMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMUStems(on root: SCNNode) {
        if root.childNode(withName: "htFMUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softArenaLetterFMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMULeaves(on root: SCNNode) {
        if root.childNode(withName: "htFMULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softArenaLetterFMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFMUBees(on root: SCNNode) {
        if root.childNode(withName: "htFMUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softArenaLetterFMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMUDew(on root: SCNNode) {
        if root.childNode(withName: "htFMUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softArenaLetterFMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFMUGrass(on root: SCNNode) {
        if root.childNode(withName: "htFMUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softArenaLetterFMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFMUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFMUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softArenaLetterFMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMUStone(on root: SCNNode) {
        if root.childNode(withName: "htFMUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softArenaLetterFMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMUSoil(on root: SCNNode) {
        if root.childNode(withName: "htFMUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArenaLetterFMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMUCloth(on root: SCNNode) {
        if root.childNode(withName: "htFMUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArenaLetterFMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMUBase(on root: SCNNode) {
        if root.childNode(withName: "htFMUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArenaLetterFMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMUShadow(on root: SCNNode) {
        if root.childNode(withName: "htFMUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArenaLetterFMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArenaLetterFMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
