import SceneKit
import UIKit

/// Soft HT SoftFarro accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarroLook3D {

    static func applyAll(on root: SCNNode) {
        addSfoBlooms(on: root)
        addSfoStems(on: root)
        addSfoLeaves(on: root)
        addSfoBees(on: root)
        addSfoDew(on: root)
        addSfoGrass(on: root)
        addSfoButterfly(on: root)
        addSfoStone(on: root)
        addSfoSoil(on: root)
        addSfoCloth(on: root)
        addSfoBase(on: root)
        addSfoShadow(on: root)
        polishSoftFarroMaterials(on: root)
    }

    private static func addSfoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSfoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfoBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarroBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfoStems(on root: SCNNode) {
        if root.childNode(withName: "htSfoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfoStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarroStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSfoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSfoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfoLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarroLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSfoBees(on root: SCNNode) {
        if root.childNode(withName: "htSfoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfoBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarroBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfoDew(on root: SCNNode) {
        if root.childNode(withName: "htSfoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfoDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarroDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSfoGrass(on root: SCNNode) {
        if root.childNode(withName: "htSfoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfoGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarroGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSfoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSfoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfoButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarroButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfoStone(on root: SCNNode) {
        if root.childNode(withName: "htSfoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfoStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarroStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSfoSoil(on root: SCNNode) {
        if root.childNode(withName: "htSfoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfoSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFarroSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfoCloth(on root: SCNNode) {
        if root.childNode(withName: "htSfoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfoCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFarroCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfoBase(on root: SCNNode) {
        if root.childNode(withName: "htSfoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfoBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFarroBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfoShadow(on root: SCNNode) {
        if root.childNode(withName: "htSfoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfoShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFarroShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarroMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
