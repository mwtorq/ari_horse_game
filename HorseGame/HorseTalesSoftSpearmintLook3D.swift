import SceneKit
import UIKit

/// Soft HT SoftSpearmint accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpearmintLook3D {

    static func applyAll(on root: SCNNode) {
        addSpmBlooms(on: root)
        addSpmStems(on: root)
        addSpmLeaves(on: root)
        addSpmBees(on: root)
        addSpmDew(on: root)
        addSpmGrass(on: root)
        addSpmButterfly(on: root)
        addSpmStone(on: root)
        addSpmSoil(on: root)
        addSpmCloth(on: root)
        addSpmBase(on: root)
        addSpmShadow(on: root)
        polishSoftSpearmintMaterials(on: root)
    }

    private static func addSpmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSpmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpmBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpearmintBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpmStems(on root: SCNNode) {
        if root.childNode(withName: "htSpmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpmStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpearmintStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSpmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSpmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpmLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpearmintLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSpmBees(on root: SCNNode) {
        if root.childNode(withName: "htSpmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpmBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpearmintBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpmDew(on root: SCNNode) {
        if root.childNode(withName: "htSpmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpmDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpearmintDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSpmGrass(on root: SCNNode) {
        if root.childNode(withName: "htSpmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpmGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpearmintGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSpmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSpmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpmButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpearmintButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpmStone(on root: SCNNode) {
        if root.childNode(withName: "htSpmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpmStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpearmintStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSpmSoil(on root: SCNNode) {
        if root.childNode(withName: "htSpmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpmSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpearmintSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpmCloth(on root: SCNNode) {
        if root.childNode(withName: "htSpmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpmCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpearmintCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpmBase(on root: SCNNode) {
        if root.childNode(withName: "htSpmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpmBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpearmintBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpmShadow(on root: SCNNode) {
        if root.childNode(withName: "htSpmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpmShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpearmintShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpearmintMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
