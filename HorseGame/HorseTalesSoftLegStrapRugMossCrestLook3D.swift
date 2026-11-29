import SceneKit
import UIKit

/// Soft HT SoftLegStrapRugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLegStrapRugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFHHBlooms(on: root)
        addFHHStems(on: root)
        addFHHLeaves(on: root)
        addFHHBees(on: root)
        addFHHDew(on: root)
        addFHHGrass(on: root)
        addFHHButterfly(on: root)
        addFHHStone(on: root)
        addFHHSoil(on: root)
        addFHHCloth(on: root)
        addFHHBase(on: root)
        addFHHShadow(on: root)
        polishSoftLegStrapRugMossCrestMaterials(on: root)
    }

    private static func addFHHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFHHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softLegStrapRugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHHStems(on root: SCNNode) {
        if root.childNode(withName: "htFHHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softLegStrapRugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFHHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softLegStrapRugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFHHBees(on root: SCNNode) {
        if root.childNode(withName: "htFHHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softLegStrapRugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHHDew(on root: SCNNode) {
        if root.childNode(withName: "htFHHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softLegStrapRugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFHHGrass(on root: SCNNode) {
        if root.childNode(withName: "htFHHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softLegStrapRugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFHHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFHHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softLegStrapRugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHHStone(on root: SCNNode) {
        if root.childNode(withName: "htFHHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softLegStrapRugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHHSoil(on root: SCNNode) {
        if root.childNode(withName: "htFHHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLegStrapRugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHHCloth(on root: SCNNode) {
        if root.childNode(withName: "htFHHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLegStrapRugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHHBase(on root: SCNNode) {
        if root.childNode(withName: "htFHHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLegStrapRugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHHShadow(on root: SCNNode) {
        if root.childNode(withName: "htFHHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLegStrapRugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLegStrapRugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
