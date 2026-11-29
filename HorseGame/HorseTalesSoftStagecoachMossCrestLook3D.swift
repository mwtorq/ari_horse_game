import SceneKit
import UIKit

/// Soft HT SoftStagecoachMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStagecoachMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMfqBlooms(on: root)
        addMfqStems(on: root)
        addMfqLeaves(on: root)
        addMfqBees(on: root)
        addMfqDew(on: root)
        addMfqGrass(on: root)
        addMfqButterfly(on: root)
        addMfqStone(on: root)
        addMfqSoil(on: root)
        addMfqCloth(on: root)
        addMfqBase(on: root)
        addMfqShadow(on: root)
        polishSoftStagecoachMossCrestMaterials(on: root)
    }

    private static func addMfqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMfqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMfqBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softStagecoachMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMfqStems(on root: SCNNode) {
        if root.childNode(withName: "htMfqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMfqStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softStagecoachMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMfqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMfqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMfqLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softStagecoachMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMfqBees(on root: SCNNode) {
        if root.childNode(withName: "htMfqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMfqBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softStagecoachMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMfqDew(on root: SCNNode) {
        if root.childNode(withName: "htMfqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMfqDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softStagecoachMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMfqGrass(on root: SCNNode) {
        if root.childNode(withName: "htMfqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMfqGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softStagecoachMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMfqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMfqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMfqButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softStagecoachMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMfqStone(on root: SCNNode) {
        if root.childNode(withName: "htMfqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMfqStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softStagecoachMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMfqSoil(on root: SCNNode) {
        if root.childNode(withName: "htMfqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMfqSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStagecoachMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMfqCloth(on root: SCNNode) {
        if root.childNode(withName: "htMfqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMfqCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStagecoachMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMfqBase(on root: SCNNode) {
        if root.childNode(withName: "htMfqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMfqBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStagecoachMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMfqShadow(on root: SCNNode) {
        if root.childNode(withName: "htMfqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMfqShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStagecoachMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStagecoachMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
