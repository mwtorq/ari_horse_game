import SceneKit
import UIKit

/// Soft HT SoftFlyingChangeMarkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlyingChangeMarkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFPCBlooms(on: root)
        addFPCStems(on: root)
        addFPCLeaves(on: root)
        addFPCBees(on: root)
        addFPCDew(on: root)
        addFPCGrass(on: root)
        addFPCButterfly(on: root)
        addFPCStone(on: root)
        addFPCSoil(on: root)
        addFPCCloth(on: root)
        addFPCBase(on: root)
        addFPCShadow(on: root)
        polishSoftFlyingChangeMarkMossCrestMaterials(on: root)
    }

    private static func addFPCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFPCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlyingChangeMarkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPCStems(on root: SCNNode) {
        if root.childNode(withName: "htFPCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlyingChangeMarkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFPCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlyingChangeMarkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFPCBees(on root: SCNNode) {
        if root.childNode(withName: "htFPCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlyingChangeMarkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPCDew(on root: SCNNode) {
        if root.childNode(withName: "htFPCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlyingChangeMarkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFPCGrass(on root: SCNNode) {
        if root.childNode(withName: "htFPCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlyingChangeMarkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFPCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFPCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlyingChangeMarkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPCStone(on root: SCNNode) {
        if root.childNode(withName: "htFPCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlyingChangeMarkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPCSoil(on root: SCNNode) {
        if root.childNode(withName: "htFPCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlyingChangeMarkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPCCloth(on root: SCNNode) {
        if root.childNode(withName: "htFPCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlyingChangeMarkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPCBase(on root: SCNNode) {
        if root.childNode(withName: "htFPCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlyingChangeMarkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPCShadow(on root: SCNNode) {
        if root.childNode(withName: "htFPCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlyingChangeMarkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlyingChangeMarkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
