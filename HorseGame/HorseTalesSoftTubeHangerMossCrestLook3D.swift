import SceneKit
import UIKit

/// Soft HT SoftTubeHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTubeHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJRVBlooms(on: root)
        addJRVStems(on: root)
        addJRVLeaves(on: root)
        addJRVBees(on: root)
        addJRVDew(on: root)
        addJRVGrass(on: root)
        addJRVButterfly(on: root)
        addJRVStone(on: root)
        addJRVSoil(on: root)
        addJRVCloth(on: root)
        addJRVBase(on: root)
        addJRVShadow(on: root)
        polishSoftTubeHangerMossCrestMaterials(on: root)
    }

    private static func addJRVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJRVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTubeHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRVStems(on root: SCNNode) {
        if root.childNode(withName: "htJRVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTubeHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJRVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTubeHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJRVBees(on root: SCNNode) {
        if root.childNode(withName: "htJRVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTubeHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRVDew(on root: SCNNode) {
        if root.childNode(withName: "htJRVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTubeHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJRVGrass(on root: SCNNode) {
        if root.childNode(withName: "htJRVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTubeHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJRVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJRVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTubeHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRVStone(on root: SCNNode) {
        if root.childNode(withName: "htJRVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTubeHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRVSoil(on root: SCNNode) {
        if root.childNode(withName: "htJRVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTubeHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRVCloth(on root: SCNNode) {
        if root.childNode(withName: "htJRVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTubeHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRVBase(on root: SCNNode) {
        if root.childNode(withName: "htJRVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTubeHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRVShadow(on root: SCNNode) {
        if root.childNode(withName: "htJRVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTubeHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTubeHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
