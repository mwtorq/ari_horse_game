import SceneKit
import UIKit

/// Soft HT SoftPodiumTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPodiumTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIZCBlooms(on: root)
        addIZCStems(on: root)
        addIZCLeaves(on: root)
        addIZCBees(on: root)
        addIZCDew(on: root)
        addIZCGrass(on: root)
        addIZCButterfly(on: root)
        addIZCStone(on: root)
        addIZCSoil(on: root)
        addIZCCloth(on: root)
        addIZCBase(on: root)
        addIZCShadow(on: root)
        polishSoftPodiumTagBarnMossCrestMaterials(on: root)
    }

    private static func addIZCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIZCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPodiumTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZCStems(on root: SCNNode) {
        if root.childNode(withName: "htIZCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPodiumTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIZCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPodiumTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIZCBees(on root: SCNNode) {
        if root.childNode(withName: "htIZCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPodiumTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZCDew(on root: SCNNode) {
        if root.childNode(withName: "htIZCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPodiumTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIZCGrass(on root: SCNNode) {
        if root.childNode(withName: "htIZCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPodiumTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIZCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIZCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPodiumTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZCStone(on root: SCNNode) {
        if root.childNode(withName: "htIZCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPodiumTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZCSoil(on root: SCNNode) {
        if root.childNode(withName: "htIZCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPodiumTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZCCloth(on root: SCNNode) {
        if root.childNode(withName: "htIZCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPodiumTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZCBase(on root: SCNNode) {
        if root.childNode(withName: "htIZCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPodiumTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZCShadow(on root: SCNNode) {
        if root.childNode(withName: "htIZCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPodiumTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPodiumTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
