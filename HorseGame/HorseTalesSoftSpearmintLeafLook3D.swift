import SceneKit
import UIKit

/// Soft HT SoftSpearmintLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpearmintLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addSmfBlooms(on: root)
        addSmfStems(on: root)
        addSmfLeaves(on: root)
        addSmfBees(on: root)
        addSmfDew(on: root)
        addSmfGrass(on: root)
        addSmfButterfly(on: root)
        addSmfStone(on: root)
        addSmfSoil(on: root)
        addSmfCloth(on: root)
        addSmfBase(on: root)
        addSmfShadow(on: root)
        polishSoftSpearmintLeafMaterials(on: root)
    }

    private static func addSmfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSmfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmfBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpearmintLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.52 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmfStems(on root: SCNNode) {
        if root.childNode(withName: "htSmfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmfStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpearmintLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.52 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSmfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmfLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpearmintLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.47)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSmfBees(on root: SCNNode) {
        if root.childNode(withName: "htSmfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmfBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpearmintLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.62)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmfDew(on root: SCNNode) {
        if root.childNode(withName: "htSmfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmfDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpearmintLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.57)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSmfGrass(on root: SCNNode) {
        if root.childNode(withName: "htSmfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmfGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpearmintLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.42)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSmfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSmfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmfButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpearmintLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.67)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmfStone(on root: SCNNode) {
        if root.childNode(withName: "htSmfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmfStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpearmintLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.67)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmfSoil(on root: SCNNode) {
        if root.childNode(withName: "htSmfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmfSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpearmintLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmfCloth(on root: SCNNode) {
        if root.childNode(withName: "htSmfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmfCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpearmintLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmfBase(on root: SCNNode) {
        if root.childNode(withName: "htSmfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmfBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpearmintLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmfShadow(on root: SCNNode) {
        if root.childNode(withName: "htSmfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmfShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpearmintLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpearmintLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
