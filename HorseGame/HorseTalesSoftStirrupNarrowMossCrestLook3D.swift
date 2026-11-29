import SceneKit
import UIKit

/// Soft HT SoftStirrupNarrowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupNarrowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHXNBlooms(on: root)
        addHXNStems(on: root)
        addHXNLeaves(on: root)
        addHXNBees(on: root)
        addHXNDew(on: root)
        addHXNGrass(on: root)
        addHXNButterfly(on: root)
        addHXNStone(on: root)
        addHXNSoil(on: root)
        addHXNCloth(on: root)
        addHXNBase(on: root)
        addHXNShadow(on: root)
        polishSoftStirrupNarrowMossCrestMaterials(on: root)
    }

    private static func addHXNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHXNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupNarrowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXNStems(on root: SCNNode) {
        if root.childNode(withName: "htHXNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupNarrowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHXNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupNarrowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHXNBees(on root: SCNNode) {
        if root.childNode(withName: "htHXNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupNarrowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXNDew(on root: SCNNode) {
        if root.childNode(withName: "htHXNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupNarrowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHXNGrass(on root: SCNNode) {
        if root.childNode(withName: "htHXNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupNarrowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHXNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHXNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupNarrowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXNStone(on root: SCNNode) {
        if root.childNode(withName: "htHXNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupNarrowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXNSoil(on root: SCNNode) {
        if root.childNode(withName: "htHXNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStirrupNarrowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXNCloth(on root: SCNNode) {
        if root.childNode(withName: "htHXNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStirrupNarrowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXNBase(on root: SCNNode) {
        if root.childNode(withName: "htHXNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStirrupNarrowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXNShadow(on root: SCNNode) {
        if root.childNode(withName: "htHXNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStirrupNarrowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupNarrowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
