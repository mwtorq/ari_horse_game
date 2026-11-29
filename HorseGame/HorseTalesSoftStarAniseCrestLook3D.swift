import SceneKit
import UIKit

/// Soft HT SoftStarAniseCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarAniseCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addStcBlooms(on: root)
        addStcStems(on: root)
        addStcLeaves(on: root)
        addStcBees(on: root)
        addStcDew(on: root)
        addStcGrass(on: root)
        addStcButterfly(on: root)
        addStcStone(on: root)
        addStcSoil(on: root)
        addStcCloth(on: root)
        addStcBase(on: root)
        addStcShadow(on: root)
        polishSoftStarAniseCrestMaterials(on: root)
    }

    private static func addStcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htStcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStcBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarAniseCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStcStems(on root: SCNNode) {
        if root.childNode(withName: "htStcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStcStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarAniseCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addStcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htStcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStcLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarAniseCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addStcBees(on root: SCNNode) {
        if root.childNode(withName: "htStcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStcBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarAniseCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStcDew(on root: SCNNode) {
        if root.childNode(withName: "htStcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStcDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarAniseCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addStcGrass(on root: SCNNode) {
        if root.childNode(withName: "htStcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStcGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarAniseCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addStcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htStcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStcButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarAniseCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStcStone(on root: SCNNode) {
        if root.childNode(withName: "htStcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStcStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarAniseCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addStcSoil(on root: SCNNode) {
        if root.childNode(withName: "htStcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStcSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStarAniseCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStcCloth(on root: SCNNode) {
        if root.childNode(withName: "htStcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStcCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStarAniseCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStcBase(on root: SCNNode) {
        if root.childNode(withName: "htStcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStcBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStarAniseCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStcShadow(on root: SCNNode) {
        if root.childNode(withName: "htStcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStcShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStarAniseCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarAniseCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
