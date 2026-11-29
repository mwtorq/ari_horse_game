import SceneKit
import UIKit

/// Soft HT SoftPodiumLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPodiumLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIZSBlooms(on: root)
        addIZSStems(on: root)
        addIZSLeaves(on: root)
        addIZSBees(on: root)
        addIZSDew(on: root)
        addIZSGrass(on: root)
        addIZSButterfly(on: root)
        addIZSStone(on: root)
        addIZSSoil(on: root)
        addIZSCloth(on: root)
        addIZSBase(on: root)
        addIZSShadow(on: root)
        polishSoftPodiumLoopBarnMossCrestMaterials(on: root)
    }

    private static func addIZSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIZSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPodiumLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZSStems(on root: SCNNode) {
        if root.childNode(withName: "htIZSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPodiumLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIZSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPodiumLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIZSBees(on root: SCNNode) {
        if root.childNode(withName: "htIZSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPodiumLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZSDew(on root: SCNNode) {
        if root.childNode(withName: "htIZSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPodiumLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIZSGrass(on root: SCNNode) {
        if root.childNode(withName: "htIZSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPodiumLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIZSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIZSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPodiumLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZSStone(on root: SCNNode) {
        if root.childNode(withName: "htIZSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPodiumLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZSSoil(on root: SCNNode) {
        if root.childNode(withName: "htIZSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPodiumLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZSCloth(on root: SCNNode) {
        if root.childNode(withName: "htIZSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPodiumLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZSBase(on root: SCNNode) {
        if root.childNode(withName: "htIZSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPodiumLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZSShadow(on root: SCNNode) {
        if root.childNode(withName: "htIZSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPodiumLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPodiumLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
