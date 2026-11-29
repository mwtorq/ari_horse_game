import SceneKit
import UIKit

/// Soft HT SoftJigsawMetalMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJigsawMetalMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEWOBlooms(on: root)
        addEWOStems(on: root)
        addEWOLeaves(on: root)
        addEWOBees(on: root)
        addEWODew(on: root)
        addEWOGrass(on: root)
        addEWOButterfly(on: root)
        addEWOStone(on: root)
        addEWOSoil(on: root)
        addEWOCloth(on: root)
        addEWOBase(on: root)
        addEWOShadow(on: root)
        polishSoftJigsawMetalMossCrestMaterials(on: root)
    }

    private static func addEWOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEWOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softJigsawMetalMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWOStems(on root: SCNNode) {
        if root.childNode(withName: "htEWOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softJigsawMetalMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEWOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softJigsawMetalMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEWOBees(on root: SCNNode) {
        if root.childNode(withName: "htEWOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softJigsawMetalMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWODew(on root: SCNNode) {
        if root.childNode(withName: "htEWODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softJigsawMetalMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEWOGrass(on root: SCNNode) {
        if root.childNode(withName: "htEWOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softJigsawMetalMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEWOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEWOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softJigsawMetalMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWOStone(on root: SCNNode) {
        if root.childNode(withName: "htEWOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softJigsawMetalMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWOSoil(on root: SCNNode) {
        if root.childNode(withName: "htEWOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJigsawMetalMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWOCloth(on root: SCNNode) {
        if root.childNode(withName: "htEWOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJigsawMetalMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWOBase(on root: SCNNode) {
        if root.childNode(withName: "htEWOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJigsawMetalMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWOShadow(on root: SCNNode) {
        if root.childNode(withName: "htEWOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJigsawMetalMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJigsawMetalMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
