import SceneKit
import UIKit

/// Soft HT SoftSideReleaseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSideReleaseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCPEBlooms(on: root)
        addCPEStems(on: root)
        addCPELeaves(on: root)
        addCPEBees(on: root)
        addCPEDew(on: root)
        addCPEGrass(on: root)
        addCPEButterfly(on: root)
        addCPEStone(on: root)
        addCPESoil(on: root)
        addCPECloth(on: root)
        addCPEBase(on: root)
        addCPEShadow(on: root)
        polishSoftSideReleaseMossCrestMaterials(on: root)
    }

    private static func addCPEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCPEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSideReleaseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPEStems(on root: SCNNode) {
        if root.childNode(withName: "htCPEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSideReleaseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPELeaves(on root: SCNNode) {
        if root.childNode(withName: "htCPELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSideReleaseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCPEBees(on root: SCNNode) {
        if root.childNode(withName: "htCPEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSideReleaseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPEDew(on root: SCNNode) {
        if root.childNode(withName: "htCPEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSideReleaseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCPEGrass(on root: SCNNode) {
        if root.childNode(withName: "htCPEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSideReleaseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCPEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCPEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSideReleaseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPEStone(on root: SCNNode) {
        if root.childNode(withName: "htCPEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSideReleaseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPESoil(on root: SCNNode) {
        if root.childNode(withName: "htCPESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSideReleaseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPECloth(on root: SCNNode) {
        if root.childNode(withName: "htCPECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSideReleaseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPEBase(on root: SCNNode) {
        if root.childNode(withName: "htCPEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSideReleaseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPEShadow(on root: SCNNode) {
        if root.childNode(withName: "htCPEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSideReleaseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSideReleaseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
