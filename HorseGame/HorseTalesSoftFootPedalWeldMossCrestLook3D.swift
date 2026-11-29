import SceneKit
import UIKit

/// Soft HT SoftFootPedalWeldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFootPedalWeldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEICBlooms(on: root)
        addEICStems(on: root)
        addEICLeaves(on: root)
        addEICBees(on: root)
        addEICDew(on: root)
        addEICGrass(on: root)
        addEICButterfly(on: root)
        addEICStone(on: root)
        addEICSoil(on: root)
        addEICCloth(on: root)
        addEICBase(on: root)
        addEICShadow(on: root)
        polishSoftFootPedalWeldMossCrestMaterials(on: root)
    }

    private static func addEICBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEICBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEICBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFootPedalWeldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEICStems(on root: SCNNode) {
        if root.childNode(withName: "htEICStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEICStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFootPedalWeldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEICLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEICLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEICLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFootPedalWeldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEICBees(on root: SCNNode) {
        if root.childNode(withName: "htEICBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEICBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFootPedalWeldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEICDew(on root: SCNNode) {
        if root.childNode(withName: "htEICDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEICDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFootPedalWeldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEICGrass(on root: SCNNode) {
        if root.childNode(withName: "htEICGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEICGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFootPedalWeldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEICButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEICButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEICButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFootPedalWeldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEICStone(on root: SCNNode) {
        if root.childNode(withName: "htEICStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEICStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFootPedalWeldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEICSoil(on root: SCNNode) {
        if root.childNode(withName: "htEICSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEICSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFootPedalWeldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEICCloth(on root: SCNNode) {
        if root.childNode(withName: "htEICCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEICCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFootPedalWeldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEICBase(on root: SCNNode) {
        if root.childNode(withName: "htEICBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEICBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFootPedalWeldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEICShadow(on root: SCNNode) {
        if root.childNode(withName: "htEICShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEICShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFootPedalWeldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFootPedalWeldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
