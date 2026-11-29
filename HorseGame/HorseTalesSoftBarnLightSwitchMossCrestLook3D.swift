import SceneKit
import UIKit

/// Soft HT SoftBarnLightSwitchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnLightSwitchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGPUBlooms(on: root)
        addGPUStems(on: root)
        addGPULeaves(on: root)
        addGPUBees(on: root)
        addGPUDew(on: root)
        addGPUGrass(on: root)
        addGPUButterfly(on: root)
        addGPUStone(on: root)
        addGPUSoil(on: root)
        addGPUCloth(on: root)
        addGPUBase(on: root)
        addGPUShadow(on: root)
        polishSoftBarnLightSwitchMossCrestMaterials(on: root)
    }

    private static func addGPUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGPUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnLightSwitchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPUStems(on root: SCNNode) {
        if root.childNode(withName: "htGPUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnLightSwitchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPULeaves(on root: SCNNode) {
        if root.childNode(withName: "htGPULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnLightSwitchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGPUBees(on root: SCNNode) {
        if root.childNode(withName: "htGPUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnLightSwitchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPUDew(on root: SCNNode) {
        if root.childNode(withName: "htGPUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnLightSwitchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGPUGrass(on root: SCNNode) {
        if root.childNode(withName: "htGPUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnLightSwitchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGPUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGPUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnLightSwitchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPUStone(on root: SCNNode) {
        if root.childNode(withName: "htGPUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnLightSwitchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPUSoil(on root: SCNNode) {
        if root.childNode(withName: "htGPUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBarnLightSwitchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPUCloth(on root: SCNNode) {
        if root.childNode(withName: "htGPUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBarnLightSwitchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPUBase(on root: SCNNode) {
        if root.childNode(withName: "htGPUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBarnLightSwitchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPUShadow(on root: SCNNode) {
        if root.childNode(withName: "htGPUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBarnLightSwitchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnLightSwitchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
