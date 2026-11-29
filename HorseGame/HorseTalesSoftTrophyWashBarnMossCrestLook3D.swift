import SceneKit
import UIKit

/// Soft HT SoftTrophyWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrophyWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIPOBlooms(on: root)
        addIPOStems(on: root)
        addIPOLeaves(on: root)
        addIPOBees(on: root)
        addIPODew(on: root)
        addIPOGrass(on: root)
        addIPOButterfly(on: root)
        addIPOStone(on: root)
        addIPOSoil(on: root)
        addIPOCloth(on: root)
        addIPOBase(on: root)
        addIPOShadow(on: root)
        polishSoftTrophyWashBarnMossCrestMaterials(on: root)
    }

    private static func addIPOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIPOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrophyWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPOStems(on root: SCNNode) {
        if root.childNode(withName: "htIPOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrophyWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIPOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrophyWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIPOBees(on root: SCNNode) {
        if root.childNode(withName: "htIPOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrophyWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPODew(on root: SCNNode) {
        if root.childNode(withName: "htIPODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrophyWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIPOGrass(on root: SCNNode) {
        if root.childNode(withName: "htIPOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrophyWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIPOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIPOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrophyWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPOStone(on root: SCNNode) {
        if root.childNode(withName: "htIPOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrophyWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPOSoil(on root: SCNNode) {
        if root.childNode(withName: "htIPOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrophyWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPOCloth(on root: SCNNode) {
        if root.childNode(withName: "htIPOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrophyWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPOBase(on root: SCNNode) {
        if root.childNode(withName: "htIPOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrophyWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPOShadow(on root: SCNNode) {
        if root.childNode(withName: "htIPOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrophyWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrophyWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
