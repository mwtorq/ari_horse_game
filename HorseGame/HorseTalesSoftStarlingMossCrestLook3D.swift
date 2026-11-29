import SceneKit
import UIKit

/// Soft HT SoftStarlingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarlingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPwqBlooms(on: root)
        addPwqStems(on: root)
        addPwqLeaves(on: root)
        addPwqBees(on: root)
        addPwqDew(on: root)
        addPwqGrass(on: root)
        addPwqButterfly(on: root)
        addPwqStone(on: root)
        addPwqSoil(on: root)
        addPwqCloth(on: root)
        addPwqBase(on: root)
        addPwqShadow(on: root)
        polishSoftStarlingMossCrestMaterials(on: root)
    }

    private static func addPwqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPwqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwqBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarlingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPwqStems(on root: SCNNode) {
        if root.childNode(withName: "htPwqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwqStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarlingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPwqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPwqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwqLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarlingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPwqBees(on root: SCNNode) {
        if root.childNode(withName: "htPwqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwqBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarlingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPwqDew(on root: SCNNode) {
        if root.childNode(withName: "htPwqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwqDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarlingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPwqGrass(on root: SCNNode) {
        if root.childNode(withName: "htPwqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwqGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarlingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPwqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPwqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwqButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarlingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPwqStone(on root: SCNNode) {
        if root.childNode(withName: "htPwqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwqStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarlingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPwqSoil(on root: SCNNode) {
        if root.childNode(withName: "htPwqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwqSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStarlingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPwqCloth(on root: SCNNode) {
        if root.childNode(withName: "htPwqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwqCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStarlingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPwqBase(on root: SCNNode) {
        if root.childNode(withName: "htPwqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwqBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStarlingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPwqShadow(on root: SCNNode) {
        if root.childNode(withName: "htPwqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwqShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStarlingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarlingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
