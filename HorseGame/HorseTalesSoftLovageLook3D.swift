import SceneKit
import UIKit

/// Soft HT SoftLovage accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLovageLook3D {

    static func applyAll(on root: SCNNode) {
        addSlvBlooms(on: root)
        addSlvStems(on: root)
        addSlvLeaves(on: root)
        addSlvBees(on: root)
        addSlvDew(on: root)
        addSlvGrass(on: root)
        addSlvButterfly(on: root)
        addSlvStone(on: root)
        addSlvSoil(on: root)
        addSlvCloth(on: root)
        addSlvBase(on: root)
        addSlvShadow(on: root)
        polishSoftLovageMaterials(on: root)
    }

    private static func addSlvBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSlvBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlvBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLovageBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlvStems(on root: SCNNode) {
        if root.childNode(withName: "htSlvStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlvStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLovageStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSlvLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSlvLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlvLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLovageLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSlvBees(on root: SCNNode) {
        if root.childNode(withName: "htSlvBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlvBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLovageBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlvDew(on root: SCNNode) {
        if root.childNode(withName: "htSlvDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlvDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLovageDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSlvGrass(on root: SCNNode) {
        if root.childNode(withName: "htSlvGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlvGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLovageGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSlvButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSlvButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlvButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLovageButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlvStone(on root: SCNNode) {
        if root.childNode(withName: "htSlvStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlvStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLovageStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSlvSoil(on root: SCNNode) {
        if root.childNode(withName: "htSlvSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlvSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLovageSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlvCloth(on root: SCNNode) {
        if root.childNode(withName: "htSlvCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlvCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLovageCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlvBase(on root: SCNNode) {
        if root.childNode(withName: "htSlvBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlvBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLovageBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlvShadow(on root: SCNNode) {
        if root.childNode(withName: "htSlvShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlvShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLovageShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLovageMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
