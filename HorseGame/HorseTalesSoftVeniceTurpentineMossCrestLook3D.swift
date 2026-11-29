import SceneKit
import UIKit

/// Soft HT SoftVeniceTurpentineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVeniceTurpentineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFAPBlooms(on: root)
        addFAPStems(on: root)
        addFAPLeaves(on: root)
        addFAPBees(on: root)
        addFAPDew(on: root)
        addFAPGrass(on: root)
        addFAPButterfly(on: root)
        addFAPStone(on: root)
        addFAPSoil(on: root)
        addFAPCloth(on: root)
        addFAPBase(on: root)
        addFAPShadow(on: root)
        polishSoftVeniceTurpentineMossCrestMaterials(on: root)
    }

    private static func addFAPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFAPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softVeniceTurpentineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAPStems(on root: SCNNode) {
        if root.childNode(withName: "htFAPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softVeniceTurpentineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFAPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softVeniceTurpentineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFAPBees(on root: SCNNode) {
        if root.childNode(withName: "htFAPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softVeniceTurpentineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAPDew(on root: SCNNode) {
        if root.childNode(withName: "htFAPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softVeniceTurpentineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFAPGrass(on root: SCNNode) {
        if root.childNode(withName: "htFAPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softVeniceTurpentineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFAPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFAPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softVeniceTurpentineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAPStone(on root: SCNNode) {
        if root.childNode(withName: "htFAPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softVeniceTurpentineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAPSoil(on root: SCNNode) {
        if root.childNode(withName: "htFAPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVeniceTurpentineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAPCloth(on root: SCNNode) {
        if root.childNode(withName: "htFAPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVeniceTurpentineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAPBase(on root: SCNNode) {
        if root.childNode(withName: "htFAPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVeniceTurpentineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAPShadow(on root: SCNNode) {
        if root.childNode(withName: "htFAPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVeniceTurpentineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVeniceTurpentineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
