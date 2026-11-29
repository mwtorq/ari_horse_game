import SceneKit
import UIKit

/// Soft HT SoftPodiumCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPodiumCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIZMBlooms(on: root)
        addIZMStems(on: root)
        addIZMLeaves(on: root)
        addIZMBees(on: root)
        addIZMDew(on: root)
        addIZMGrass(on: root)
        addIZMButterfly(on: root)
        addIZMStone(on: root)
        addIZMSoil(on: root)
        addIZMCloth(on: root)
        addIZMBase(on: root)
        addIZMShadow(on: root)
        polishSoftPodiumCaseBarnMossCrestMaterials(on: root)
    }

    private static func addIZMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIZMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPodiumCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZMStems(on root: SCNNode) {
        if root.childNode(withName: "htIZMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPodiumCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIZMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPodiumCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIZMBees(on root: SCNNode) {
        if root.childNode(withName: "htIZMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPodiumCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZMDew(on root: SCNNode) {
        if root.childNode(withName: "htIZMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPodiumCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIZMGrass(on root: SCNNode) {
        if root.childNode(withName: "htIZMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPodiumCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIZMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIZMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPodiumCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZMStone(on root: SCNNode) {
        if root.childNode(withName: "htIZMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPodiumCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZMSoil(on root: SCNNode) {
        if root.childNode(withName: "htIZMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPodiumCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZMCloth(on root: SCNNode) {
        if root.childNode(withName: "htIZMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPodiumCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZMBase(on root: SCNNode) {
        if root.childNode(withName: "htIZMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPodiumCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZMShadow(on root: SCNNode) {
        if root.childNode(withName: "htIZMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPodiumCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPodiumCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
