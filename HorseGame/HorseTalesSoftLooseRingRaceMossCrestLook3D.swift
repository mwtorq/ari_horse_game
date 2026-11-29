import SceneKit
import UIKit

/// Soft HT SoftLooseRingRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLooseRingRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGLMBlooms(on: root)
        addGLMStems(on: root)
        addGLMLeaves(on: root)
        addGLMBees(on: root)
        addGLMDew(on: root)
        addGLMGrass(on: root)
        addGLMButterfly(on: root)
        addGLMStone(on: root)
        addGLMSoil(on: root)
        addGLMCloth(on: root)
        addGLMBase(on: root)
        addGLMShadow(on: root)
        polishSoftLooseRingRaceMossCrestMaterials(on: root)
    }

    private static func addGLMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGLMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softLooseRingRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLMStems(on root: SCNNode) {
        if root.childNode(withName: "htGLMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softLooseRingRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGLMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softLooseRingRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGLMBees(on root: SCNNode) {
        if root.childNode(withName: "htGLMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softLooseRingRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLMDew(on root: SCNNode) {
        if root.childNode(withName: "htGLMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softLooseRingRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGLMGrass(on root: SCNNode) {
        if root.childNode(withName: "htGLMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softLooseRingRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGLMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGLMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softLooseRingRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLMStone(on root: SCNNode) {
        if root.childNode(withName: "htGLMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softLooseRingRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLMSoil(on root: SCNNode) {
        if root.childNode(withName: "htGLMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLooseRingRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLMCloth(on root: SCNNode) {
        if root.childNode(withName: "htGLMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLooseRingRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLMBase(on root: SCNNode) {
        if root.childNode(withName: "htGLMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLooseRingRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLMShadow(on root: SCNNode) {
        if root.childNode(withName: "htGLMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLooseRingRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLooseRingRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
