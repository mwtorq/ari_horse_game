import SceneKit
import UIKit

/// Soft HT SoftPodiumHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPodiumHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIZJBlooms(on: root)
        addIZJStems(on: root)
        addIZJLeaves(on: root)
        addIZJBees(on: root)
        addIZJDew(on: root)
        addIZJGrass(on: root)
        addIZJButterfly(on: root)
        addIZJStone(on: root)
        addIZJSoil(on: root)
        addIZJCloth(on: root)
        addIZJBase(on: root)
        addIZJShadow(on: root)
        polishSoftPodiumHangerMossCrestMaterials(on: root)
    }

    private static func addIZJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIZJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPodiumHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZJStems(on root: SCNNode) {
        if root.childNode(withName: "htIZJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPodiumHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIZJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPodiumHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIZJBees(on root: SCNNode) {
        if root.childNode(withName: "htIZJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPodiumHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZJDew(on root: SCNNode) {
        if root.childNode(withName: "htIZJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPodiumHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIZJGrass(on root: SCNNode) {
        if root.childNode(withName: "htIZJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPodiumHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIZJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIZJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPodiumHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZJStone(on root: SCNNode) {
        if root.childNode(withName: "htIZJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPodiumHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZJSoil(on root: SCNNode) {
        if root.childNode(withName: "htIZJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPodiumHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZJCloth(on root: SCNNode) {
        if root.childNode(withName: "htIZJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPodiumHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZJBase(on root: SCNNode) {
        if root.childNode(withName: "htIZJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPodiumHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZJShadow(on root: SCNNode) {
        if root.childNode(withName: "htIZJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPodiumHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPodiumHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
