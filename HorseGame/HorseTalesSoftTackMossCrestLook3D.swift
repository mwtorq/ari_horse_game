import SceneKit
import UIKit

/// Soft HT SoftTackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMbwBlooms(on: root)
        addMbwStems(on: root)
        addMbwLeaves(on: root)
        addMbwBees(on: root)
        addMbwDew(on: root)
        addMbwGrass(on: root)
        addMbwButterfly(on: root)
        addMbwStone(on: root)
        addMbwSoil(on: root)
        addMbwCloth(on: root)
        addMbwBase(on: root)
        addMbwShadow(on: root)
        polishSoftTackMossCrestMaterials(on: root)
    }

    private static func addMbwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMbwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbwBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMbwStems(on root: SCNNode) {
        if root.childNode(withName: "htMbwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbwStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMbwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMbwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbwLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMbwBees(on root: SCNNode) {
        if root.childNode(withName: "htMbwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbwBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMbwDew(on root: SCNNode) {
        if root.childNode(withName: "htMbwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbwDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMbwGrass(on root: SCNNode) {
        if root.childNode(withName: "htMbwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbwGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMbwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMbwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbwButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMbwStone(on root: SCNNode) {
        if root.childNode(withName: "htMbwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbwStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMbwSoil(on root: SCNNode) {
        if root.childNode(withName: "htMbwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbwSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMbwCloth(on root: SCNNode) {
        if root.childNode(withName: "htMbwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbwCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMbwBase(on root: SCNNode) {
        if root.childNode(withName: "htMbwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbwBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMbwShadow(on root: SCNNode) {
        if root.childNode(withName: "htMbwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbwShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
