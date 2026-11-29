import SceneKit
import UIKit

/// Soft HT SoftTwitchLoopMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTwitchLoopMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBAVBlooms(on: root)
        addBAVStems(on: root)
        addBAVLeaves(on: root)
        addBAVBees(on: root)
        addBAVDew(on: root)
        addBAVGrass(on: root)
        addBAVButterfly(on: root)
        addBAVStone(on: root)
        addBAVSoil(on: root)
        addBAVCloth(on: root)
        addBAVBase(on: root)
        addBAVShadow(on: root)
        polishSoftTwitchLoopMossCrestMaterials(on: root)
    }

    private static func addBAVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBAVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAVBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTwitchLoopMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAVStems(on root: SCNNode) {
        if root.childNode(withName: "htBAVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAVStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTwitchLoopMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBAVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBAVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAVLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTwitchLoopMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBAVBees(on root: SCNNode) {
        if root.childNode(withName: "htBAVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAVBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTwitchLoopMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAVDew(on root: SCNNode) {
        if root.childNode(withName: "htBAVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAVDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTwitchLoopMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBAVGrass(on root: SCNNode) {
        if root.childNode(withName: "htBAVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAVGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTwitchLoopMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBAVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBAVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAVButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTwitchLoopMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAVStone(on root: SCNNode) {
        if root.childNode(withName: "htBAVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAVStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTwitchLoopMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBAVSoil(on root: SCNNode) {
        if root.childNode(withName: "htBAVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAVSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTwitchLoopMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAVCloth(on root: SCNNode) {
        if root.childNode(withName: "htBAVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAVCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTwitchLoopMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAVBase(on root: SCNNode) {
        if root.childNode(withName: "htBAVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAVBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTwitchLoopMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAVShadow(on root: SCNNode) {
        if root.childNode(withName: "htBAVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAVShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTwitchLoopMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTwitchLoopMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
