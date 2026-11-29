import SceneKit
import UIKit

/// Soft HT SoftTrophyEngraveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrophyEngraveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIPUBlooms(on: root)
        addIPUStems(on: root)
        addIPULeaves(on: root)
        addIPUBees(on: root)
        addIPUDew(on: root)
        addIPUGrass(on: root)
        addIPUButterfly(on: root)
        addIPUStone(on: root)
        addIPUSoil(on: root)
        addIPUCloth(on: root)
        addIPUBase(on: root)
        addIPUShadow(on: root)
        polishSoftTrophyEngraveMossCrestMaterials(on: root)
    }

    private static func addIPUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIPUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrophyEngraveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPUStems(on root: SCNNode) {
        if root.childNode(withName: "htIPUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrophyEngraveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPULeaves(on root: SCNNode) {
        if root.childNode(withName: "htIPULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrophyEngraveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIPUBees(on root: SCNNode) {
        if root.childNode(withName: "htIPUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrophyEngraveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPUDew(on root: SCNNode) {
        if root.childNode(withName: "htIPUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrophyEngraveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIPUGrass(on root: SCNNode) {
        if root.childNode(withName: "htIPUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrophyEngraveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIPUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIPUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrophyEngraveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPUStone(on root: SCNNode) {
        if root.childNode(withName: "htIPUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrophyEngraveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPUSoil(on root: SCNNode) {
        if root.childNode(withName: "htIPUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrophyEngraveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPUCloth(on root: SCNNode) {
        if root.childNode(withName: "htIPUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrophyEngraveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPUBase(on root: SCNNode) {
        if root.childNode(withName: "htIPUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrophyEngraveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPUShadow(on root: SCNNode) {
        if root.childNode(withName: "htIPUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrophyEngraveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrophyEngraveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
