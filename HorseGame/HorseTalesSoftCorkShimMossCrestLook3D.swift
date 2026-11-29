import SceneKit
import UIKit

/// Soft HT SoftCorkShimMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCorkShimMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEGOBlooms(on: root)
        addEGOStems(on: root)
        addEGOLeaves(on: root)
        addEGOBees(on: root)
        addEGODew(on: root)
        addEGOGrass(on: root)
        addEGOButterfly(on: root)
        addEGOStone(on: root)
        addEGOSoil(on: root)
        addEGOCloth(on: root)
        addEGOBase(on: root)
        addEGOShadow(on: root)
        polishSoftCorkShimMossCrestMaterials(on: root)
    }

    private static func addEGOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEGOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCorkShimMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGOStems(on root: SCNNode) {
        if root.childNode(withName: "htEGOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCorkShimMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEGOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCorkShimMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEGOBees(on root: SCNNode) {
        if root.childNode(withName: "htEGOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCorkShimMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGODew(on root: SCNNode) {
        if root.childNode(withName: "htEGODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCorkShimMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEGOGrass(on root: SCNNode) {
        if root.childNode(withName: "htEGOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCorkShimMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEGOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEGOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCorkShimMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGOStone(on root: SCNNode) {
        if root.childNode(withName: "htEGOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCorkShimMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGOSoil(on root: SCNNode) {
        if root.childNode(withName: "htEGOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCorkShimMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGOCloth(on root: SCNNode) {
        if root.childNode(withName: "htEGOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCorkShimMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGOBase(on root: SCNNode) {
        if root.childNode(withName: "htEGOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCorkShimMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGOShadow(on root: SCNNode) {
        if root.childNode(withName: "htEGOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCorkShimMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCorkShimMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
