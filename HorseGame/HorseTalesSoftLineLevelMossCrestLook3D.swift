import SceneKit
import UIKit

/// Soft HT SoftLineLevelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLineLevelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCZOBlooms(on: root)
        addCZOStems(on: root)
        addCZOLeaves(on: root)
        addCZOBees(on: root)
        addCZODew(on: root)
        addCZOGrass(on: root)
        addCZOButterfly(on: root)
        addCZOStone(on: root)
        addCZOSoil(on: root)
        addCZOCloth(on: root)
        addCZOBase(on: root)
        addCZOShadow(on: root)
        polishSoftLineLevelMossCrestMaterials(on: root)
    }

    private static func addCZOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCZOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLineLevelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZOStems(on root: SCNNode) {
        if root.childNode(withName: "htCZOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLineLevelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCZOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLineLevelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCZOBees(on root: SCNNode) {
        if root.childNode(withName: "htCZOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLineLevelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZODew(on root: SCNNode) {
        if root.childNode(withName: "htCZODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLineLevelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCZOGrass(on root: SCNNode) {
        if root.childNode(withName: "htCZOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLineLevelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCZOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCZOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLineLevelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZOStone(on root: SCNNode) {
        if root.childNode(withName: "htCZOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLineLevelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZOSoil(on root: SCNNode) {
        if root.childNode(withName: "htCZOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLineLevelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZOCloth(on root: SCNNode) {
        if root.childNode(withName: "htCZOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLineLevelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZOBase(on root: SCNNode) {
        if root.childNode(withName: "htCZOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLineLevelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZOShadow(on root: SCNNode) {
        if root.childNode(withName: "htCZOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLineLevelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLineLevelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
