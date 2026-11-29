import SceneKit
import UIKit

/// Soft HT SoftStirrupSpongeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupSpongeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHWUBlooms(on: root)
        addHWUStems(on: root)
        addHWULeaves(on: root)
        addHWUBees(on: root)
        addHWUDew(on: root)
        addHWUGrass(on: root)
        addHWUButterfly(on: root)
        addHWUStone(on: root)
        addHWUSoil(on: root)
        addHWUCloth(on: root)
        addHWUBase(on: root)
        addHWUShadow(on: root)
        polishSoftStirrupSpongeMossCrestMaterials(on: root)
    }

    private static func addHWUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHWUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupSpongeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWUStems(on root: SCNNode) {
        if root.childNode(withName: "htHWUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupSpongeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWULeaves(on root: SCNNode) {
        if root.childNode(withName: "htHWULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupSpongeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHWUBees(on root: SCNNode) {
        if root.childNode(withName: "htHWUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupSpongeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWUDew(on root: SCNNode) {
        if root.childNode(withName: "htHWUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupSpongeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHWUGrass(on root: SCNNode) {
        if root.childNode(withName: "htHWUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupSpongeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHWUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHWUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupSpongeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWUStone(on root: SCNNode) {
        if root.childNode(withName: "htHWUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupSpongeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWUSoil(on root: SCNNode) {
        if root.childNode(withName: "htHWUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStirrupSpongeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWUCloth(on root: SCNNode) {
        if root.childNode(withName: "htHWUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStirrupSpongeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWUBase(on root: SCNNode) {
        if root.childNode(withName: "htHWUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStirrupSpongeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWUShadow(on root: SCNNode) {
        if root.childNode(withName: "htHWUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStirrupSpongeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupSpongeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
