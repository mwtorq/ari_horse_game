import SceneKit
import UIKit

/// Soft HT SoftStallMatBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallMatBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFQNBlooms(on: root)
        addFQNStems(on: root)
        addFQNLeaves(on: root)
        addFQNBees(on: root)
        addFQNDew(on: root)
        addFQNGrass(on: root)
        addFQNButterfly(on: root)
        addFQNStone(on: root)
        addFQNSoil(on: root)
        addFQNCloth(on: root)
        addFQNBase(on: root)
        addFQNShadow(on: root)
        polishSoftStallMatBarnMossCrestMaterials(on: root)
    }

    private static func addFQNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFQNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallMatBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQNStems(on root: SCNNode) {
        if root.childNode(withName: "htFQNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallMatBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFQNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallMatBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFQNBees(on root: SCNNode) {
        if root.childNode(withName: "htFQNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallMatBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQNDew(on root: SCNNode) {
        if root.childNode(withName: "htFQNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallMatBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFQNGrass(on root: SCNNode) {
        if root.childNode(withName: "htFQNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallMatBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFQNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFQNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallMatBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQNStone(on root: SCNNode) {
        if root.childNode(withName: "htFQNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallMatBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQNSoil(on root: SCNNode) {
        if root.childNode(withName: "htFQNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStallMatBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQNCloth(on root: SCNNode) {
        if root.childNode(withName: "htFQNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStallMatBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQNBase(on root: SCNNode) {
        if root.childNode(withName: "htFQNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStallMatBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQNShadow(on root: SCNNode) {
        if root.childNode(withName: "htFQNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStallMatBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallMatBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
