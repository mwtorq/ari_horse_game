import SceneKit
import UIKit

/// Soft HT SoftHelmetLinerBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetLinerBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addICNBlooms(on: root)
        addICNStems(on: root)
        addICNLeaves(on: root)
        addICNBees(on: root)
        addICNDew(on: root)
        addICNGrass(on: root)
        addICNButterfly(on: root)
        addICNStone(on: root)
        addICNSoil(on: root)
        addICNCloth(on: root)
        addICNBase(on: root)
        addICNShadow(on: root)
        polishSoftHelmetLinerBarnMossCrestMaterials(on: root)
    }

    private static func addICNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htICNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetLinerBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICNStems(on root: SCNNode) {
        if root.childNode(withName: "htICNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetLinerBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htICNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetLinerBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addICNBees(on root: SCNNode) {
        if root.childNode(withName: "htICNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetLinerBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICNDew(on root: SCNNode) {
        if root.childNode(withName: "htICNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetLinerBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addICNGrass(on root: SCNNode) {
        if root.childNode(withName: "htICNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetLinerBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addICNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htICNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetLinerBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICNStone(on root: SCNNode) {
        if root.childNode(withName: "htICNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetLinerBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICNSoil(on root: SCNNode) {
        if root.childNode(withName: "htICNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHelmetLinerBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICNCloth(on root: SCNNode) {
        if root.childNode(withName: "htICNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHelmetLinerBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICNBase(on root: SCNNode) {
        if root.childNode(withName: "htICNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHelmetLinerBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICNShadow(on root: SCNNode) {
        if root.childNode(withName: "htICNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHelmetLinerBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetLinerBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
