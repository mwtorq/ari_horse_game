import SceneKit
import UIKit

/// Soft HT SoftThyroidCollarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThyroidCollarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCMABlooms(on: root)
        addCMAStems(on: root)
        addCMALeaves(on: root)
        addCMABees(on: root)
        addCMADew(on: root)
        addCMAGrass(on: root)
        addCMAButterfly(on: root)
        addCMAStone(on: root)
        addCMASoil(on: root)
        addCMACloth(on: root)
        addCMABase(on: root)
        addCMAShadow(on: root)
        polishSoftThyroidCollarMossCrestMaterials(on: root)
    }

    private static func addCMABlooms(on root: SCNNode) {
        if root.childNode(withName: "htCMABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softThyroidCollarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMAStems(on root: SCNNode) {
        if root.childNode(withName: "htCMAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softThyroidCollarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMALeaves(on root: SCNNode) {
        if root.childNode(withName: "htCMALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softThyroidCollarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCMABees(on root: SCNNode) {
        if root.childNode(withName: "htCMABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softThyroidCollarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMADew(on root: SCNNode) {
        if root.childNode(withName: "htCMADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softThyroidCollarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCMAGrass(on root: SCNNode) {
        if root.childNode(withName: "htCMAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softThyroidCollarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCMAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCMAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softThyroidCollarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMAStone(on root: SCNNode) {
        if root.childNode(withName: "htCMAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softThyroidCollarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMASoil(on root: SCNNode) {
        if root.childNode(withName: "htCMASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softThyroidCollarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMACloth(on root: SCNNode) {
        if root.childNode(withName: "htCMACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softThyroidCollarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMABase(on root: SCNNode) {
        if root.childNode(withName: "htCMABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softThyroidCollarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMAShadow(on root: SCNNode) {
        if root.childNode(withName: "htCMAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softThyroidCollarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThyroidCollarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
